module "vnet_vending" {
  source   = "Azure/lz-vending/azurerm"
  version  = "v6.0.0"
  location = "SoutheastAsia"

  # subscription id where resources will be created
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
  # resource group variables
  resource_group_creation_enabled = true
  resource_groups                 = var.resource_groups

  # virtual network variables
  virtual_network_enabled = true
  virtual_networks        = var.virtual_networks

  # network security group variables
  network_security_group_enabled = true
  network_security_groups        = var.network_security_groups

  # custom route table
  route_table_enabled = true
  route_tables        = var.route_tables

}