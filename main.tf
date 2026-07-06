variable "rgs" {}
variable "vnet" {}
variable "subnet" {}


module "rgs" {
    source = "../child-module/Resource-group"
    rgs = var.rgs
 
}

module "vnet" {
    depends_on = [ module.rgs ]
    source = "../child-module/Virtual_network"
    vnet = var.vnet
  
}

module "subnet" {
    depends_on = [ module.vnet ]
    source = "../child-module/subnet"
    subnet = var.subnet
  
}