variable "network_name" {
  description = "The name of the VPC network."
  type        = string
}

variable "subnet_cidr" {
  description = "The CIDR range for the subnet."
  type        = string
}

variable "subnet_name" {
  description = "The name of the subnet."
  type        = string
}

variable "region" {
  description = "The region where the network will be created."
  type        = string
  default     = "us-central1"
}

variable "enable_private_ip" {
  description = "Enable private IP for the subnet."
  type        = bool
  default     = true
}

variable "secondary_ip_range" {
  description = "Secondary IP range for the subnet."
  type        = string
  default     = ""
}