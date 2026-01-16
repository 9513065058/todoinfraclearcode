module "resource_group" {
  source   = "../ChildModule/rg"
  rg_child = var.rg_parent
}

module "vnet" {
  depends_on = [ module.resource_group ]
  source = "../ChildModule/vnet"
  vnet_child = var.vnet_parent  
}

module "subnet" {
  depends_on = [ module.vnet ]
  source = "../ChildModule/subnet"
  subnet_child = var.subnet_parent
}

module "vm" {
  depends_on = [ module.resource_group ]
  source = "../ChildModule/vm"
  vm_child = var.vm_parent
}

module "nic" {
  depends_on = [module.subnet, module.pip]
  source     = "../ChildModule/nic"
  nic_child  = var.nic_parent
}

module "nsg" {
  source = "../ChildModule/nsg"
  nsg_child = var.nsg_parent
  
}

module "pip" {
  source = "../ChildModule/pip"
  pip_child = var.pip_parent
}