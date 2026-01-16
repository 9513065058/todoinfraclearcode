variable "vm_child" {
  description = "vmkliyevariableset"
  type = map(object({
    vm_name = string
    location = string
    rg_name = string
    nic_name = string
    vm_size = string
    admin_username = string
    admin_password =  string
  }))
}
