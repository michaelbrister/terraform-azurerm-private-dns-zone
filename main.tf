resource "azurerm_private_dns_zone" "this" {
  resource_group_name = var.resource_group_name
  name                = var.name
  tags                = local.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "this" {
  name                  = var.link_name
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.this.name
  virtual_network_id    = var.virtual_network_id
  tags                  = local.tags
}

resource "azurerm_private_dns_a_record" "wildcard" {
  count               = var.wildcard == null ? 0 : 1
  name                = "*"
  resource_group_name = var.resource_group_name
  zone_name           = azurerm_private_dns_zone.this.name
  ttl                 = var.wildcard.ttl
  records             = [var.wildcard.address]
}
