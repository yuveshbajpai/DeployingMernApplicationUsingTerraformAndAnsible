
variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "Central India"
}

variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
  default     = "rg-travelmemory-dev"
}

variable "project_name" {
  description = "Project identifier"
  type        = string
  default     = "travelmemory"
}

variable "admin_username" {
  description = "Linux VM administrator username"
  type        = string
  default     = "azureadmin"
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  type        = string
}


variable "admin_ip_cidr" {
  description = "Your public IP address for SSH access"
  type        = string
}

