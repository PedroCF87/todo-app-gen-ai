variable "min_instances" {
  description = "The minimum number of instances in the instance group."
  type        = number
  default     = 1
}

variable "max_instances" {
  description = "The maximum number of instances in the instance group."
  type        = number
  default     = 5
}

variable "target_cpu_utilization" {
  description = "The target CPU utilization for auto-scaling."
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

variable "network_name" {
  description = "The name of the VPC network."
  type        = string
  default     = "nextjs-todo-network"
}

variable "subnet_cidr" {
  description = "The CIDR range for the subnet."
  type        = string
  default     = "10.0.0.0/24"
}

variable "instance_name" {
  description = "The name of the VM instance."
  type        = string
  default     = "nextjs-todo-instance"
}

variable "machine_type" {
  description = "The machine type for the VM instance."
  type        = string
  default     = "e2-medium"
}

variable "boot_disk_size" {
  description = "The size of the boot disk in GB."
  type        = number
  default     = 20
}

variable "enable_ssl" {
  description = "Enable SSL for the application."
  type        = bool
  default     = true
}

variable "backup_bucket_name" {
  description = "The name of the Cloud Storage bucket for backups."
  type        = string
}

variable "monitoring_enabled" {
  description = "Enable monitoring and logging."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags for resource management and cost tracking."
  type        = list(string)
  default     = ["nextjs", "todo", "gcp"]
}
variable "subnet_name" {
  description = "Name of the subnet."
  type        = string
  default     = "default-subnet"
}

variable "firewall_rule_name" {
  description = "Name for the firewall rule."
  type        = string
}

variable "allowed_ips" {
  description = "List of allowed IPs for firewall."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "bucket_name" {
  description = "Name of the GCS bucket."
  type        = string
}

variable "iam_roles" {
  description = "List of IAM roles to assign."
  type        = list(string)
  default     = []
}

variable "service_account_name" {
  description = "Name of the service account."
  type        = string
}

variable "user_email" {
  description = "User email for IAM bindings."
  type        = string
}

variable "service_account_display_name" {
  description = "Display name for the service account."
  type        = string
}

variable "domain_name" {
  description = "Domain name for SSL certificate."
  type        = string
}

variable "ssl_certificate_name" {
  description = "Name for the SSL certificate."
  type        = string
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

variable "target_size" {
  description = "Target size for autoscaler."
  type        = number
  default     = 1
}

variable "alert_email" {
  description = "Email for alert notifications."
  type        = string
  default     = ""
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