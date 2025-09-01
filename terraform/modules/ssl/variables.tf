variable "certificate_name" {
  description = "The name of the SSL certificate."
  type        = string
}

variable "certificate_description" {
  description = "Description for the SSL certificate."
  type        = string
  default     = ""
}

variable "private_key_path" {
  description = "Path to the private key file."
  type        = string
}

variable "certificate_path" {
  description = "Path to the certificate file."
  type        = string
}

variable "proxy_name" {
  description = "Name for the HTTPS proxy."
  type        = string
}

variable "url_map_id" {
  description = "ID of the URL map."
  type        = string
}

variable "forwarding_rule_name" {
  description = "Name for the forwarding rule."
  type        = string
}

variable "ip_address" {
  description = "IP address for the forwarding rule."
  type        = string
}
variable "ssl_certificate_name" {
  description = "The name of the SSL certificate."
  type        = string
}

variable "ssl_private_key" {
  description = "The private key for the SSL certificate."
  type        = string
  sensitive   = true
}

variable "ssl_certificate" {
  description = "The SSL certificate data."
  type        = string
}

variable "managed_ssl" {
  description = "Boolean to indicate if the SSL certificate should be managed by Google."
  type        = bool
  default     = false
}

variable "domain_name" {
  description = "The domain name for which the SSL certificate is issued."
  type        = string
}