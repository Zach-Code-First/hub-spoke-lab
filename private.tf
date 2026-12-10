data "azurerm_resource_group" "private_blob" {
  name = var.resource_group_name
}

locals {
  private_storage_name = "stpriv9dc6a5d44d"
  reports_container_id = "${data.azurerm_resource_group.private_blob.id}/providers/Microsoft.Storage/storageAccounts/${local.private_storage_name}/blobServices/default/containers/reports"
}

resource "azurerm_storage_blob" "hello" {
  name                 = "hello.txt"
  storage_container_id = local.reports_container_id
  type                 = "Block"
  source_content       = "Written by Terraform through the hub runner."
}
