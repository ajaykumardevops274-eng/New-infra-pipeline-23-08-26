module"resource_group" {

    source = "../Child module/Resource group"

    rgs = var.p_rgs
}

module "virtual_network" {

    depends_on = [ module.resource_group ]

    source = "../Child module/Virtual Network"

    c_vnet = var.p_vnet
}


module "subnetwork" {

    depends_on = [ module.virtual_network ]
    source = "../Child module/Subnetwork"

    c_sbnet = var.p_sbnet
}

module "publicip" {

    depends_on = [ module.resource_group ]

    source = "../Child module/public ip"

    c_pip = var.p_pip
}

module "Network_interface" {

    depends_on = [ module.subnetwork,module.publicip ]

    source = "../Child module/Network interface card"

    c_nic = var.p_nic
}