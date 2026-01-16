resource "azurerm_subnet" "subnet" {
    for_each = var.subnet_child
  name                 = each.value.subnet_name
  resource_group_name  = each.value.rg_name
  virtual_network_name = each.value.vnet_name
  address_prefixes     = each.value.address_prefixes
}

resource "azurerm_subnet_network_security_group_association" "nsg_subnet_associtaion" {
  for_each = var.subnet_child
  subnet_id                 = azurerm_subnet.subnet[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsgdata[each.key].id
}

data "azurerm_network_security_group" "nsgdata" {
  for_each = var.subnet_child
  name                = each.value.nsg_name
  resource_group_name = each.value.rg_name
}
