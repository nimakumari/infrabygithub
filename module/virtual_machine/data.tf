data "azurerm_network_interface" "nicblock" {
    for_each = var.child_virtualmachine
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}
