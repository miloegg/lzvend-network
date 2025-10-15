subscription_id = "0450884c-0ba2-44d8-81e5-ab63e21fe7b8"

resource_groups = {
  "bdospokerg1" = {
    name     = "bdospokerg1"
    location = "southeastasia"

    tags = {
      environment = "production"
      owner       = "infra-team"
    }
  }

  "bdospokerg2" = {
    name     = "bdospokerg2"
    location = "australiaeast"

    tags = {
      environment = "staging"
      project     = "web-app"
    }
  }
}





virtual_networks = {
  one = {
    name               = "bdospoke1-vnet"
    location           = "SoutheastAsia"
    resource_group_key = "bdospokerg1"
    address_space      = ["192.168.1.0/24"]
    dns_servers        = ["10.0.1.4"]
    subnets = {
      subnet1 = {
        name             = "subnet1"
        address_prefixes = ["192.168.1.0/25"]
        network_security_group = {
          # id = "/subscriptions/0450884c-0ba2-44d8-81e5-ab63e21fe7b8/resourceGroups/bdospokerg1/providers/Microsoft.Network/networkSecurityGroups/frontend-nsg"
          key_reference = "frontend-nsg"
        }
      }
      subnet2 = {
        name             = "subnet2"
        address_prefixes = ["192.168.1.128/25"]
        network_security_group = {
          # id = "/subscriptions/0450884c-0ba2-44d8-81e5-ab63e21fe7b8/resourceGroups/bdospokerg1/providers/Microsoft.Network/networkSecurityGroups/frontend-nsg"
          key_reference = "frontend-nsg"
        }
        route_table = {
          key_reference = "rt-backend"
        }
      }
    }

    vwan_connection_enabled = true
    vwan_hub_resource_id    = "/subscriptions/0fb0d3b2-5b3a-4db0-8e5e-d5459592651d/resourceGroups/rgbdo7-hub1-southeastasia/providers/Microsoft.Network/virtualHubs/bdo7vwan-hub1-southeastasia"

    vwan_security_configuration = {
      routing_intent_enabled  = true
      secure_internet_traffic = false
      secure_private_traffic  = true
    }

  }
  two = {
    name               = "bdospoke2-vnet"
    location           = "AustraliaEast"
    resource_group_key = "bdospokerg2"
    address_space      = ["192.168.2.0/24"]
    dns_servers        = ["10.0.1.4"]
    subnets = {
      subnet2 = {
        name             = "subnet2"
        address_prefixes = ["192.168.2.0/25"]
        network_security_group = {
          # id = "/subscriptions/0450884c-0ba2-44d8-81e5-ab63e21fe7b8/resourceGroups/bdospokerg2/providers/Microsoft.Network/networkSecurityGroups/backend-nsg"
          key_reference = "backend-nsg"
        }
      }
    }

    vwan_connection_enabled = true
    # vwan_hub_resource_id    = data.terraform_remote_state.alz_output.outputs.virtual_wan_virtual_hub_resource_ids["primary"]
    vwan_hub_resource_id = "/subscriptions/0fb0d3b2-5b3a-4db0-8e5e-d5459592651d/resourceGroups/rgbdo7-hub1-southeastasia/providers/Microsoft.Network/virtualHubs/bdo7vwan-hub1-southeastasia"

    vwan_security_configuration = {
      routing_intent_enabled  = true
      secure_internet_traffic = true
      secure_private_traffic  = true
    }

  }
}


network_security_groups = {
  "frontend-nsg" = {
    name               = "frontend-nsg"
    resource_group_key = "bdospokerg1"
    location           = "SoutheastAsia"

    tags = {
      environment = "production"
      team        = "frontend"
    }

    security_rules = {
      "allow-web" = {
        name                       = "allow-web"
        access                     = "Allow"
        direction                  = "Inbound"
        priority                   = 100
        protocol                   = "Tcp"
        source_address_prefix      = "*"
        source_port_range          = "*"
        destination_address_prefix = "*"
        destination_port_range     = "443"
      }

      "deny-ssh-outbound" = {
        name                       = "deny-ssh-outbound"
        access                     = "Deny"
        direction                  = "Outbound"
        priority                   = 4096
        protocol                   = "Tcp"
        source_address_prefix      = "*"
        source_port_range          = "*"
        destination_address_prefix = "*"
        destination_port_range     = "22"
      }
    }
  }

  "backend-nsg" = {
    name               = "backend-nsg"
    resource_group_key = "bdospokerg2"
    location           = "AustraliaEast"

    security_rules = {
      "allow-internal-ssh" = {
        name                       = "allow-internal-ssh"
        access                     = "Allow"
        direction                  = "Inbound"
        priority                   = 200
        protocol                   = "Tcp"
        source_address_prefixes    = ["10.1.0.0/16", "10.2.0.0/16"]
        source_port_range          = "*"
        destination_address_prefix = "*"
        destination_port_range     = "22"
      }

      "deny-public-traffic" = {
        name                       = "deny-public-traffic"
        access                     = "Deny"
        direction                  = "Inbound"
        priority                   = 300
        protocol                   = "*"
        source_address_prefix      = "Internet"
        source_port_range          = "*"
        destination_address_prefix = "*"
        destination_port_range     = "*"
      }
    }
  }
}

route_tables = {
  rt-backend = {
    name                          = "rt-backend"
    location                      = "southeastasia"
    resource_group_key            = "bdospokerg1"
    bgp_route_propagation_enabled = true
    tags = {
      environment = "prod"
      owner       = "network-team"
    }

    routes = {
      to-azurefw = {
        name                   = "to-azurefw"
        address_prefix         = "0.0.0.0/0"
        next_hop_type          = "VirtualAppliance"
        next_hop_in_ip_address = "10.0.1.4"
      }
    }
  }
}
