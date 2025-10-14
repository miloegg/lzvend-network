module "vnet_vending" {
  source   = "Azure/lz-vending/azurerm"
  version  = "v5.1.2"
  location = "SoutheastAsia"

  subscription_id   = var.subscription_id
  disable_telemetry = true

  /*
  resource_group_creation_enabled = true
  resource_groups = {
    bdospokerg1 = {
      name     = "bdospokerg1"
      location = "SoutheastAsia"
    }
    bdospokerg2 = {
      name     = "bdospokerg2"
      location = "EastAsia"
    }
  }
*/

  # virtual network variables
  virtual_network_enabled        = true
  virtual_networks               = var.virtual_networks
  network_security_group_enabled = true
  network_security_groups        = var.network_security_groups

}