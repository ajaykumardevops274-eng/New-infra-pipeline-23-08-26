resource "azurerm_network_interface" "nic" {

    for_each = var.c_nic

    name = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name

    ip_configuration {
      name = each.value.configname
      private_ip_address_allocation = each.value.private_ip_address_allocation
      subnet_id = data.azurerm_subnet.sbnets[each.key].id
      public_ip_address_id = data.azurerm_public_ip.pips[each.key].id
    }
}