variable "network_name" {
  description = "The name of the VPC network."
  type        = string
}

variable "allowed_ip_ranges" {
  description = "List of allowed IP ranges."
  type        = list(string)
}
variable "firewall_rule_name" {
  description = "The name of the firewall rule."
  type        = string
}

variable "allowed_ips" {
  description = "List of IP ranges that are allowed to access the VM."
  type        = list(string)
}

variable "source_tags" {
  description = "List of source tags to apply to the firewall rule."
  type        = list(string)
  default     = []
}

variable "target_tags" {
  description = "List of target tags to apply to the firewall rule."
  type        = list(string)
  default     = []
}

variable "allowed_protocols" {
  description = "List of protocols and ports that are allowed."
  type        = list(string)
  default     = ["tcp:80", "tcp:443"]
}