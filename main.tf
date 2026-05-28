resource "azurerm_resource_group" "dipt_rg" {
  for_each = var.resource_group_dipt
  name     = each.key
  location = each.value
}
resource "azurerm_storage_account" "storage_account_dipt" {
  depends_on               = [azurerm_resource_group.dipt_rg]
  for_each                 = var.storage_account_dipt
  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier              = each.value.account_tier
  account_replication_type = each.value.account_replication_type
}
resource "azurerm_storage_container" "container-dipt" {
  for_each              = var.container-dipt
  name                  = each.value.name
  storage_account_name  = each.value.storage_account_name
  container_access_type = each.value.container_access_type
}