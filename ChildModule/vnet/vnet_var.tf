variable "vnet_child" {
    description = "vnetkliyevariableset"
    type = map(object({
        vnet_name = string
        location = string
        rg_name = string        

    }))  
}