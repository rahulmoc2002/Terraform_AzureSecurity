locals {
  project_name = "azuread-iac"
  environment  = "dev"
  owner        = "rahul"

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    Owner       = local.owner
  }
}
