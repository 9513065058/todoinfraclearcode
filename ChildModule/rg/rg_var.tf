variable "rg_child" {
    description = "rgklievariableset"
    type = map(object({
      rg_name = string
      location = string 
    }))
  
}