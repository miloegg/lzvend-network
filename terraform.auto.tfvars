subscription_id = "68be2809-9674-447c-a43d-261ef2862c29"

virtual_networks = {
  one = {
    name                = "bdospoke1-vnet"
    location            = "SoutheastAsia"
    resource_group_name = "bdospokerg1"
    address_space       = ["192.168.1.0/24"]
    dns_servers         = ["10.0.1.4"]
    subnets = {
      subnet1 = {
        name             = "subnet1"
        address_prefixes = ["192.168.1.0/25"]
      }
    }
    vwan_connection_enabled = true
    vwan_hub_resource_id    = "/subscriptions/0fb0d3b2-5b3a-4db0-8e5e-d5459592651d/resourceGroups/rgbdo7-hub1-southeastasia/providers/Microsoft.Network/virtualHubs/bdo7vwan-hub1-southeastasia"

    vwan_security_configuration = {
      routing_intent_enabled  = true
      secure_internet_traffic = true
    }

  }
}
