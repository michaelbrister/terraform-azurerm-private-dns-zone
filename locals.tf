locals {
  default_tags = var.enable_default_tags ? {
    Environment = var.environment
    Workload    = var.workload
    ManagedBy   = "Terraform"
  } : {}
  tags = merge(local.default_tags, var.tags)
}
