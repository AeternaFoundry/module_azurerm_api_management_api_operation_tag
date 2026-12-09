resource "azurerm_api_management_api_operation_tag" "api_management_api_operation_tags" {
  for_each = var.api_management_api_operation_tags

  api_operation_id = each.value.api_operation_id
  display_name     = each.value.display_name
  name             = each.value.name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

