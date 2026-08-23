data "azurerm_vm "vms" {

  for_each = var.c_vm
  name                 = each.value.nic_name
  resource_group_name  = each.value.resource_group_name
}

 