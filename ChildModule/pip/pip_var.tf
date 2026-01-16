variable "pip_child" {
  type = map(object({
    pip_name = string
    location = string
    rg_name  = string
  }))
}
