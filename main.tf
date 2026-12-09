resource "azurerm_virtual_network_dns_servers" "virtual_network_dns_servers" {
  for_each = var.virtual_network_dns_servers

  virtual_network_id = each.value.virtual_network_id
  dns_servers        = each.value.dns_servers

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

