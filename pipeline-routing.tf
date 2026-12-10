resource "azurerm_route_table" "pipeline_demo" {
  name                = "rt-pipeline-${local.suffix}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = local.tags
}
