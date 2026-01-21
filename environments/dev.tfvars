environment     = "dev"
location        = "EastUS2"
project         = "demo"
vm_size         = "Standard_B1s"
network_cidr    = "10.1.0.0/16"
subnet_cidrs = {
  web = "10.1.1.0/24"
}
allowed_ssh_ips = ["0.0.0.0/0"]
tags = {
  CostCenter = "engineering"
}
