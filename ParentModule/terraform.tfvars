rg_parent = {
  "pehla_rg" = {
    rg_name     = "rg1"
    location = "eastus"
  }
  "dusra_rg" = {
    rg_name     = "rg2"
    location = "eastus"
  }
}

vnet_parent = {
  "pehla_vnet" = {
     vnet_name = "vnet1"
     location = "eastus"
     rg_name = "rg1"
  }
}

subnet_parent = {
  "subnet1" ={
     subnet_name = "subnet1"
     rg_name = "rg1"
     vnet_name = "vnet1"
     address_prefixes = ["10.0.1.0/24"]
     nsg_name = "nsg1"
  }
    "subnet2" ={
     subnet_name = "subnet2"
     rg_name = "rg1"
     vnet_name = "vnet1"
     address_prefixes = ["10.0.2.0/24"]
     nsg_name = "nsg2"
  }
}

vm_parent = {
  "vm1" ={
    vm_name = "vm1"
    location = "eastus"
    rg_name = "rg1"
    nic_name = "nic1"
    vm_size = "Standard_F2"
    admin_username = "adminuser"
    admin_password = "adminuser@12345"
  }
    "vm2" ={
    vm_name = "vm2"
    location = "eastus"
    rg_name = "rg1"
    nic_name = "nic2"
    vm_size = "Standard_F2"
    admin_username = "adminuser"
    admin_password = "adminuser@12345"
  }
}

nic_parent = {
  "nic1" ={
    nic_name = "nic1"
    location = "eastus"
    rg_name = "rg1"
    subnet_name ="subnet1"
    vnet_name ="vnet1"
    pip_name = "pip1" 
    ip_configurations = [
      {
        ip_name                     = "internal"
      private_ip_address_allocation = "Dynamic"
      }
    ]  
}
"nic2" ={
    nic_name = "nic2"
    location = "eastus"
    rg_name = "rg1"
    subnet_name ="subnet2"
    vnet_name ="vnet1"
    pip_name = "pip2" 
    ip_configurations = [
      {
        ip_name                     = "internal"
      private_ip_address_allocation = "Dynamic"
      }
    ]  
}
}

nsg_parent = {
  "nsg1" ={
    nsg_name = "nsg1"
    location = "eastus"
    rg_name = "rg1"
  }
    "nsg2" ={
    nsg_name = "nsg2"
    location = "eastus"
    rg_name = "rg1"
  }
}

pip_parent = {
  "pip1" ={
    pip_name = "pip1"
    location = "eastus"
    rg_name = "rg1"
  }
  "pip2" ={
    pip_name = "pip2"
    location = "eastus"
    rg_name = "rg1"
  }
}
