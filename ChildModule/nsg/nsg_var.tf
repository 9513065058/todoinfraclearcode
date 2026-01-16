variable "nsg_child" {
  type = map(object({
    nsg_name = string
    location = string
    rg_name  = string
  }))
}
