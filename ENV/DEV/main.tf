module "mrg" {
    source = "../../module/azurerm_resource_group"
    rgs = var.rgdetails
}

module "mvnet" {
    depends_on = [module.mrg]
    source = "../../module/azurerm_virtual_network"
    vnets = var.vnetdetails
}

module "msubnet" {
     depends_on = [module.mrg , module.mvnet]
     source = "../../Module/azurerm_subnet"
     subnets = var.subnetdetails
}

module "mpip" {
     depends_on = [module.mrg]
     source = "../../Module/azurerm_public_ip"
     pips = var.pipdetails
}

module "mvm" {
     depends_on = [module.mrg,module.mvnet,module.msubnet,module.mpip]
     source = "../../Module/azurerm_virtual_machine"
     vms = var.vmdetails
}