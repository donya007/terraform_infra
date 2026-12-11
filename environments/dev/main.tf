

module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}


module "virtual_networks" {
  depends_on = [module.resource_group]

  source = "../../modules/azurerm_virtual_network"
  vnets  = var.vnets
}


module "subnets" {
  depends_on = [module.virtual_networks]

  source = "../../modules/azurerm_subnet"
  snets  = var.snets
}


module "public_ip" {
  depends_on = [module.resource_group]

  source = "../../modules/azurerm_public_ip"
  pips   = var.pips


}


# module "storage_account" {
#     depends_on = [ module.resource_group ]

#     source = "../../modules/azurerm_storage_account"
#     sa = var.chandni  
# }


# module "network_interface" {
#   source = "../../modules/azurerm_network_interface"
#   nics   = var.nics

#   depends_on = [ module.network_interface]
# }

# module "virtual_machine" {
#   depends_on = [module.public_ip, module.subnets]
#   source     = "../../modules/azurerm_virtual_machine"
#   vms        = var.vms
# }