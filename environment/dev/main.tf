module "rgs" {
  source   = "../../module/resourcegrp"
  child_rg = var.parent_rg

}

module "vnets" {
  depends_on = [module.rgs]
  source     = "../../module/vnet"
  child_vnet = var.parent_vnet

}

module "subnets" {
  depends_on   = [module.vnets]
  source       = "../../module/subnet"
  child_subnet = var.parent_subnet
}
module "pips" {
  depends_on     = [module.rgs]
  source         = "../../module/pip"
  child_publicip = var.parent_publicip
}

module "nic" {
  depends_on = [module.subnets]
  source     = "../../module/nic"
  child_nic  = var.parent_nic
}

module "virtual_machine" {
  depends_on           = [module.nic]
  source               = "../../module/virtual_machine"
  child_virtualmachine = var.parent_vm

}
