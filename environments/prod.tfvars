environment     = "prod"
location        = "EastUS2"
project         = "demo"
vm_size         = "Standard_D2s_v3"
network_cidr    = "10.0.0.0/16"
subnet_cidrs = {
  web = "10.0.1.0/24"
}
allowed_ssh_ips = ["203.0.113.0/24"] # example corp office
tags = {
  CostCenter = "production"
  Compliance = "SOC2"
}
