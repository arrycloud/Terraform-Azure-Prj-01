variable "environment" {
  type        = string
  description = "Logical environment name (dev/stage/prod)"
  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Environment must be dev, stage or prod."
  }
}

variable "location" {
  type        = string
  description = "Azure region for all resources"
  default     = "EastUS2"
}

variable "project" {
  type        = string
  description = "Project name used in resource naming"
  default     = "demo"
}

variable "vm_size" {
  type        = string
  description = "Azure VM size"
  default     = "Standard_B2s"
}

variable "admin_username" {
  type        = string
  description = "Linux VM admin username"
  default     = "azureuser"
}

variable "network_cidr" {
  type        = string
  description = "CIDR block for the VNet"
  default     = "10.0.0.0/16"
}

variable "subnet_cidrs" {
  type        = map(string)
  description = "Subnet CIDRs"
  default = {
    web = "10.0.1.0/24"
  }
}

variable "allowed_ssh_ips" {
  type        = list(string)
  description = "Public IPs allowed to SSH (CIDR notation)"
  default     = ["0.0.0.0/0"] # tighten in prod
}

variable "tags" {
  type        = map(string)
  description = "Baseline tags applied to every resource"
  default     = {}
}
