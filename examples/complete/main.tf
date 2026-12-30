provider "azurerm" {
  features {}
}

module "private_dns_zone" {
  source              = "../.."
  resource_group_name = "rg-orders-dev-eus-01"
  name                = "privatelink.azurecr.io"
  workload            = "orders"
  environment         = "dev"
  link_name           = "link-cr-vnet-orders-dev-eus-01"
  virtual_network_id  = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders-dev-eus-01/providers/Microsoft.Network/virtualNetworks/vnet-orders-dev-eus-01"
  wildcard            = { address = "10.10.0.4", ttl = 300 }
  tags                = { ManagedBy = "platform" }
}
