# Azure Private Dns Zone

## Usage

Place the calling root beside this module, configure AzureRM there and replace the sample values.

```hcl
module "private_dns_zone" {
  source              = "../terraform-azurerm-private-dns-zone"
  resource_group_name = "rg-orders-dev-eus-01"
  name                = "privatelink.azurecr.io"
  workload            = "orders"
  environment         = "dev"
  link_name           = "link-cr-vnet-orders-dev-eus-01"
  virtual_network_id  = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders-dev-eus-01/providers/Microsoft.Network/virtualNetworks/vnet-orders-dev-eus-01"
}
```

See the [basic example](examples/basic) and [complete example](examples/complete) for full configurations.

## Terratest

Run `make test` for offline input checks. Run `make test-integration` for the Go suite, including mocked Terraform plans and validation of both examples. The tests use temporary directories and do not provision Azure resources.

## Module checks

Run `make docs` after changing the interface. Run `make check` for formatting, validation, TFLint, mocked tests, documentation drift and a Trivy configuration scan. Run `make test-integration` for the provider-backed mock suite. See the CI workflow for tool versions and sibling repositories required alongside this checkout.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_private_dns_a_record.wildcard](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/private_dns_a_record) | resource |
| [azurerm_private_dns_zone.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/private_dns_zone) | resource |
| [azurerm_private_dns_zone_virtual_network_link.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/private_dns_zone_virtual_network_link) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_enable_default_tags"></a> [enable\_default\_tags](#input\_enable\_default\_tags) | When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags. | `bool` | `true` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment for the private dns zone. | `string` | n/a | yes |
| <a name="input_link_name"></a> [link\_name](#input\_link\_name) | Link name for the private dns zone. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Name for the private dns zone. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group name for the private dns zone. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of resource tags to apply to the resources. Overrides default tags on matching keys. | `map(string)` | `{}` | no |
| <a name="input_virtual_network_id"></a> [virtual\_network\_id](#input\_virtual\_network\_id) | Virtual network id for the private dns zone. | `string` | n/a | yes |
| <a name="input_wildcard"></a> [wildcard](#input\_wildcard) | Wildcard for the private dns zone. | `object({ address = string, ttl = number })` | `null` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | Workload for the private dns zone. | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | Id of the private dns zone. |
| <a name="output_name"></a> [name](#output\_name) | Name of the private dns zone. |
<!-- END_TF_DOCS -->