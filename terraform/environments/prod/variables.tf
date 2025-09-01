variable "domain_name" {
  description = "Domain name for SSL certificate."
  type        = string
  default     = "prod.example.com"
}
variable "subnet_cidr" {
  description = "CIDR block for the subnet."
  type        = string
  default     = "10.0.0.0/24"
}

variable "firewall_rule_name" {
  description = "Name for the firewall rule."
  type        = string
  default     = "prod-firewall"
}

variable "allowed_ips" {
  description = "List of allowed IPs for firewall."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "bucket_name" {
  description = "Name of the GCS bucket."
  type        = string
  default     = "prod-todo-backup-bucket"
}

variable "service_account_name" {
  description = "Name of the service account."
  type        = string
  default     = "prod-todo-sa"
}

variable "user_email" {
  description = "User email for IAM bindings."
  type        = string
  default     = "prod@example.com"
}

variable "service_account_display_name" {
  description = "Display name for the service account."
  type        = string
  default     = "Prod Todo Service Account"
}

variable "iam_roles" {
  description = "List of IAM roles to assign."
  type        = list(string)
  default     = ["roles/storage.objectAdmin", "roles/logging.logWriter"]
}

variable "ssl_private_key" {
  description = "Private key for SSL certificate."
  type        = string
  default     = ""
}

variable "ssl_certificate" {
  description = "SSL certificate content."
  type        = string
  default     = ""
}

variable "alert_email" {
  description = "Email for alert notifications."
  type        = string
  default     = "prod-alerts@example.com"
}

variable "monitoring_service_account" {
  description = "Service account for monitoring."
  type        = string
  default     = ""
}

variable "notification_channel_id" {
  description = "Notification channel ID for monitoring."
  type        = string
  default     = ""
}


variable "target_cpu_utilization" {
  description = "Target CPU utilization for autoscaler."
  type        = number
  default     = 0.6
}
variable "project_id" {
  description = "The ID of the Google Cloud project."
  type        = string
}

variable "region" {
  description = "The region where resources will be created."
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The zone where resources will be created."
  type        = string
  default     = "us-central1-a"
}

variable "instance_name" {
  description = "The name of the VM instance."
  type        = string
  default     = "nextjs-todo-app-instance"
}

variable "machine_type" {
  description = "The machine type for the VM instance."
  type        = string
  default     = "e2-medium"
}

variable "network_name" {
  description = "The name of the VPC network."
  type        = string
  default     = "nextjs-todo-network"
}

variable "subnet_name" {
  description = "The name of the subnet."
  type        = string
  default     = "nextjs-todo-subnet"
}

variable "subnet_cidr" {
  description = "The CIDR range for the subnet."
  type        = string
  default     = "10.0.0.0/24"
}

variable "backup_bucket_name" {
  description = "The name of the Cloud Storage bucket for backups."
  type        = string
  default     = "nextjs-todo-backup-bucket"
}

variable "enable_ssl" {
  description = "Enable SSL for the application."
  type        = bool
  default     = true
}

variable "ssl_certificate_name" {
  description = "The name of the SSL certificate."
  type        = string
  default     = "nextjs-todo-ssl-cert"
}

variable "monitoring_enabled" {
  description = "Enable monitoring and logging."
  type        = bool
  default     = true
}