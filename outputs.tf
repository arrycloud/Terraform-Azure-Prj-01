output "resource_group_name" {
  value = module.rg.name
}

output "public_ip_address" {
  value     = module.compute.public_ip
  sensitive = false
}

output "vm_id" {
  value = module.compute.vm_id
}

output "vnet_name" {
  value = module.network.vnet_name
}
