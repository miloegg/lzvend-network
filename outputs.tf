# map of resource group ids created by the module
output "resource_group_resource_ids" {
  value = module.vnet_vending.resource_group_resource_ids
}

# map of virtual network ids created by the module
output "virtual_network_resource_ids" {
  value = module.vnet_vending.virtual_network_resource_ids
}
