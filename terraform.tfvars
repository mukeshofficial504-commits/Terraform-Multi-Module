rgs = {
    rg1 ={
        name = "humana"
        location = "centralindia"
    }
}

vnet = {
    Vnet1 = {
    name = "human-virtual-network"
    resource_group = "humana"
    location = "centralindia"
     address_space  = ["10.143.0.0/16"]
}
}

subnet = {
    subnet1 = {
        name = "frontend-subnet"
        resource_group = "humana"
        virtual_network_name = "humana-virual-network"
        address_prefixes = ["10.143.1.0/24"]
    }

    subnet2 = {
        name = "backend-subnet"
        resource_group = "humana"
        virtual_network_name = "humana-virual-network"
        address_prefixes = ["10.143.2.0/24"]
    }
}