mock_provider "azurerm" {}

variables {
  resource_group_name = "rg-orders-dev-eus-01"
  name                = "privatelink.azurecr.io"
  workload            = "Orders"
  environment         = "dev"
  link_name           = "link-cr-vnet-orders-dev-eus-01"
  virtual_network_id  = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders-dev-eus-01/providers/Microsoft.Network/virtualNetworks/vnet-orders-dev-eus-01"
  wildcard            = { address = "10.10.0.4", ttl = 300 }
  tags                = { ManagedBy = "platform" }
}

run "resolved_name" {
  command = plan
  assert {
    condition     = output.name == "privatelink.azurecr.io"
    error_message = "Failed resolved name check."
  }
}

run "private_dns_zone_settings" {
  command = plan
  assert {
    condition     = azurerm_private_dns_zone_virtual_network_link.this.virtual_network_id == var.virtual_network_id && azurerm_private_dns_a_record.wildcard[0].name == "*" && one(azurerm_private_dns_a_record.wildcard[0].records) == "10.10.0.4"
    error_message = "Failed private dns zone settings check."
  }
}

run "no_wildcard" {
  command = plan
  variables { wildcard = null }
  assert {
    condition     = length(azurerm_private_dns_a_record.wildcard) == 0
    error_message = "Failed no wildcard check."
  }
}
