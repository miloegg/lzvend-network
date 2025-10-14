subscription_id = "0450884c-0ba2-44d8-81e5-ab63e21fe7b8"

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
        network_security_group = {
          key_reference = "web-nsg"
        }
      }
    }
    resource_group_lock_enabled = false
    vwan_connection_enabled     = true
    vwan_hub_resource_id        = "/subscriptions/0fb0d3b2-5b3a-4db0-8e5e-d5459592651d/resourceGroups/rgbdo7-hub1-southeastasia/providers/Microsoft.Network/virtualHubs/bdo7vwan-hub1-southeastasia"

    vwan_security_configuration = {
      routing_intent_enabled  = true
      secure_internet_traffic = true
    }

  }
  two = {
    name                = "bdospoke2-vnet"
    location            = "AustraliaEast"
    resource_group_name = "bdospokerg2"
    address_space       = ["192.168.2.0/24"]
    dns_servers         = ["10.0.1.4"]
    subnets = {
      subnet2 = {
        name             = "subnet2"
        address_prefixes = ["192.168.2.0/25"]
        network_security_group = {
          key_reference = "internal-nsg"
        }
      }
    }
    resource_group_lock_enabled = false
    vwan_connection_enabled     = true
    # vwan_hub_resource_id    = data.terraform_remote_state.alz_output.outputs.virtual_wan_virtual_hub_resource_ids["primary"]
    vwan_hub_resource_id = "/subscriptions/0fb0d3b2-5b3a-4db0-8e5e-d5459592651d/resourceGroups/rgbdo7-hub1-southeastasia/providers/Microsoft.Network/virtualHubs/bdo7vwan-hub1-southeastasia"

    vwan_security_configuration = {
      routing_intent_enabled  = true
      secure_internet_traffic = true
    }

  }
}


network_security_groups = {
  "web-nsg" = {
    name                = "web-nsg"
    location            = "SoutheastAsia"
    resource_group_name = "bdospokerg1"

    tags = {
      environment = "production"
      project     = "webapp"
    }

    security_rules = {
      "allow-http" = {
        name                       = "allow-http"
        access                     = "Allow"
        direction                  = "Inbound"
        priority                   = 100
        protocol                   = "Tcp"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
        destination_port_range     = "80"
      }

      "allow-https" = {
        name                       = "allow-https"
        access                     = "Allow"
        direction                  = "Inbound"
        priority                   = 110
        protocol                   = "Tcp"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
        destination_port_range     = "443"
      }

      "deny-all-outbound" = {
        name                       = "deny-all-outbound"
        access                     = "Deny"
        direction                  = "Outbound"
        priority                   = 4000
        protocol                   = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
        destination_port_range     = "*"
      }
    }
  }

  "internal-nsg" = {
    name                = "internal-nsg"
    location            = "AustraliaEast"
    resource_group_name = "bdospokerg2"

    security_rules = {
      "allow-internal-ssh" = {
        name                       = "allow-internal-ssh"
        access                     = "Allow"
        direction                  = "Inbound"
        priority                   = 200
        protocol                   = "Tcp"
        source_address_prefixes    = ["10.0.0.0/24", "10.0.1.0/24"]
        destination_address_prefix = "*"
        destination_port_range     = "22"
      }
    }
  }
}
