# Terraform configuration block - specifies required provider versions
terraform {
  required_version = ">= 1.0"
  
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0" # Use latest stable 3.x version
    }
  }
}

# Azure Resource Manager provider configuration
provider "azurerm" {
  features {
    # Enable features block - required for azurerm provider v2.0+
    # You can configure provider-level features here (e.g., VM deletion behavior)
  }
  
  # Optionally, you can specify subscription_id, tenant_id, etc.
  # If not specified, it will use Azure CLI authentication or environment variables
}
