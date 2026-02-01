# ============================================================
# General Variables
# ============================================================

variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
  default     = "rg-windows-vm-dev"
}

variable "location" {
  description = "Azure region where resources will be deployed"
  type        = string
  default     = "East US"
}

variable "environment" {
  description = "Environment tag value (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Owner tag value for resource tracking"
  type        = string
  default     = "myazurecloud"
}

# ============================================================
# Networking Variables
# ============================================================

variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
  default     = "vnet-windows-vm"
}

variable "vnet_address_space" {
  description = "Address space for the Virtual Network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_name" {
  description = "Name of the Subnet"
  type        = string
  default     = "subnet-windows-vm"
}

variable "subnet_address_prefix" {
  description = "Address prefix for the Subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "nsg_name" {
  description = "Name of the Network Security Group"
  type        = string
  default     = "nsg-windows-vm"
}

variable "public_ip_name" {
  description = "Name of the Public IP address"
  type        = string
  default     = "pip-windows-vm"
}

variable "nic_name" {
  description = "Name of the Network Interface"
  type        = string
  default     = "nic-windows-vm"
}

variable "allowed_rdp_source_ip" {
  description = "Your public IP address that will be allowed to RDP into the VM (format: x.x.x.x/32)"
  type        = string
  # Must be provided in terraform.tfvars - no default for security
}

# ============================================================
# Virtual Machine Variables
# ============================================================

variable "vm_name" {
  description = "Name of the Windows Virtual Machine"
  type        = string
  default     = "vm-windows-server"
}

variable "vm_size" {
  description = "Size of the Virtual Machine"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Administrator username for the Windows VM"
  type        = string
  default     = "azureadmin"
  
  validation {
    condition     = length(var.admin_username) >= 1 && length(var.admin_username) <= 20
    error_message = "Admin username must be between 1 and 20 characters."
  }
}

variable "admin_password" {
  description = "Administrator password for the Windows VM (must meet complexity requirements)"
  type        = string
  sensitive   = true # Mark as sensitive to prevent display in logs
  
  validation {
    condition     = length(var.admin_password) >= 12
    error_message = "Admin password must be at least 12 characters long."
  }
}

variable "os_disk_size_gb" {
  description = "Size of the OS disk in GB"
  type        = number
  default     = 127
}

variable "os_disk_storage_type" {
  description = "Storage account type for OS disk (Standard_LRS, Premium_LRS, etc.)"
  type        = string
  default     = "Standard_LRS"
}

variable "windows_server_sku" {
  description = "Windows Server SKU to deploy"
  type        = string
  default     = "2022-datacenter-azure-edition"
}
