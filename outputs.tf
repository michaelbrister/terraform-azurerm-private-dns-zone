output "id" {
  description = "Id of the private dns zone."
  value       = azurerm_private_dns_zone.this.id
}

output "name" {
  description = "Name of the private dns zone."
  value       = azurerm_private_dns_zone.this.name
}
