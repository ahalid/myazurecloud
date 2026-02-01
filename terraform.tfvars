# ============================================================
# Terraform Variables - Example Values
# ============================================================
# Copy this file and customize the values for your environment
# IMPORTANT: Keep this file secure - it contains sensitive information

# General Configuration
resource_group_name = "rg-windows-vm-dev"
location            = "East US"
environment         = "dev"
owner               = "myazurecloud"

# Networking Configuration
vnet_name               = "vnet-windows-vm"
vnet_address_space      = ["10.0.0.0/16"]
subnet_name             = "subnet-windows-vm"
subnet_address_prefix   = "10.0.1.0/24"
nsg_name                = "nsg-windows-vm"
public_ip_name          = "pip-windows-vm"
nic_name                = "nic-windows-vm"

# SECURITY: Replace with YOUR public IP address
# Get your IP: https://ifconfig.me/ or run 'curl ifconfig.me' in terminal
# Format must be: x.x.x.x/32 (CIDR notation with /32 for single IP)
allowed_rdp_source_ip   = "203.0.113.0/32"  # CHANGE THIS TO YOUR IP!

# Virtual Machine Configuration
vm_name                 = "vm-windows-server"
vm_size                 = "Standard_B2s"
admin_username          = "azureadmin"

# IMPORTANT: Use a strong password that meets Azure requirements:
# - At least 12 characters long
# - Contains uppercase, lowercase, numbers, and special characters
admin_password          = "P@ssw0rd123!SecureMe"  # CHANGE THIS!

os_disk_size_gb         = 127
os_disk_storage_type    = "Standard_LRS"
windows_server_sku      = "2022-datacenter-azure-edition"
