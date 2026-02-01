# ============================================================
# Resource Group
# ============================================================

# Create a resource group to contain all resources
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    environment = var.environment
    owner       = var.owner
  }
}

# ============================================================
# Virtual Network & Subnet
# ============================================================

# Create a virtual network for the VM
resource "azurerm_virtual_network" "main" {
  name                = var.vnet_name
  address_space       = var.vnet_address_space
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tags = {
    environment = var.environment
    owner       = var.owner
  }
}

# Create a subnet within the virtual network
resource "azurerm_subnet" "main" {
  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [var.subnet_address_prefix]
}

# ============================================================
# Network Security Group & Rules
# ============================================================

# Create a Network Security Group to control inbound/outbound traffic
resource "azurerm_network_security_group" "main" {
  name                = var.nsg_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tags = {
    environment = var.environment
    owner       = var.owner
  }
}

# NSG Rule: Allow RDP from specific public IP only
resource "azurerm_network_security_rule" "allow_rdp" {
  name                        = "AllowRDPFromMyIP"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = var.allowed_rdp_source_ip # Your public IP (e.g., "1.2.3.4/32")
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.main.name
}

# NSG Rule: Deny all other inbound traffic (lower priority)
resource "azurerm_network_security_rule" "deny_all_inbound" {
  name                        = "DenyAllInbound"
  priority                    = 4096 # Lower priority (higher number) than allow rules
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.main.name
}

# Associate the NSG with the subnet
resource "azurerm_subnet_network_security_group_association" "main" {
  subnet_id                 = azurerm_subnet.main.id
  network_security_group_id = azurerm_network_security_group.main.id

  # Ensure NSG rules are created before association
  depends_on = [
    azurerm_network_security_rule.allow_rdp,
    azurerm_network_security_rule.deny_all_inbound
  ]
}

# ============================================================
# Public IP Address
# ============================================================

# Create a public IP address for the VM (Static allocation)
resource "azurerm_public_ip" "main" {
  name                = var.public_ip_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  allocation_method   = "Static" # Use Static for production; Dynamic for dev/test
  sku                 = "Standard" # Standard SKU required for availability zones

  tags = {
    environment = var.environment
    owner       = var.owner
  }
}

# ============================================================
# Network Interface
# ============================================================

# Create a network interface for the VM
resource "azurerm_network_interface" "main" {
  name                = var.nic_name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  # IP Configuration - associates the NIC with the subnet and public IP
  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.main.id
    private_ip_address_allocation = "Dynamic" # Azure assigns private IP automatically
    public_ip_address_id          = azurerm_public_ip.main.id
  }

  tags = {
    environment = var.environment
    owner       = var.owner
  }
}

# ============================================================
# Windows Virtual Machine
# ============================================================

# Create the Windows Server Virtual Machine
resource "azurerm_windows_virtual_machine" "main" {
  name                = var.vm_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password

  # Attach the network interface created above
  network_interface_ids = [
    azurerm_network_interface.main.id,
  ]

  # OS Disk configuration
  os_disk {
    name                 = "${var.vm_name}-osdisk"
    caching              = "ReadWrite"
    storage_account_type = var.os_disk_storage_type
    disk_size_gb         = var.os_disk_size_gb
  }

  # Source image - Windows Server 2022 Datacenter
  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = var.windows_server_sku
    version   = "latest" # Always use the latest patched image
  }

  # Enable boot diagnostics (requires storage account or use managed storage)
  boot_diagnostics {
    # Leave empty to use managed storage account (recommended)
  }

  tags = {
    environment = var.environment
    owner       = var.owner
  }

  # Ensure public IP and NIC are ready before VM creation
  depends_on = [
    azurerm_network_interface.main,
    azurerm_public_ip.main
  ]
}
