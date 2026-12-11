

resource "azurerm_storage_account" "storage" {
  for_each =  var.sa
  name = each.value.1
  location = each.value.location
  resource_group_name = each.value.rg_name
  account_tier = "Standard"
  account_replication_type = "LRS"
  
}