variable "region" {
  description = "The region where resources will be created."
  type        = string
  default     = "us-central1"
}
variable "subnet_cidr" {
  description = "CIDR block for the subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "firewall_rule_name" {
  description = "Name for the firewall rule."
  type        = string
  default     = "dev-firewall"
}

variable "allowed_ips" {
  description = "List of allowed IPs for firewall."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "storage_bucket_name" {
  description = "Name of the GCS bucket."
  type        = string
  default     = "dev-todo-backup-bucket"
}

variable "project_id" {
  description = "GCP project ID."
  type        = string
}

variable "ssl_certificate_name" {
  description = "Name for the SSL certificate."
  type        = string
  default     = "dev-todo-ssl-cert"
}

variable "domain_name" {
  description = "Domain name for SSL certificate."
  type        = string
  default     = "dev.example.com"
}

variable "service_account_name" {
  description = "Name of the service account."
  type        = string
  default     = "dev-todo-sa"
}

variable "user_email" {
  description = "User email for IAM bindings."
  type        = string
  default     = "your-email@example.com"
}

variable "service_account_display_name" {
  description = "Display name for the service account."
  type        = string
  default     = "Dev Todo Service Account"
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
  default     = "dev-alerts@example.com"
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

variable "min_instance_count" {
  description = "Minimum number of instances for autoscaler."
  type        = number
  default     = 1
}

variable "max_instance_count" {
  description = "Maximum number of instances for autoscaler."
  type        = number
  default     = 1
}

variable "autoscaler_target_cpu_utilization" {
  description = "Target CPU utilization for autoscaler."
  type        = number
  default     = 0.6
}
variable "instance_name" {
  description = "The name of the VM instance."
  type        = string
}

variable "machine_type" {
  description = "The machine type for the VM instance."
  type        = string
  default     = "e2-micro"
}

variable "zone" {
  description = "The zone where the VM instance will be created."
  type        = string
  default     = "us-central1-a"
}

variable "network_name" {
  description = "The name of the network to attach the VM instance."
  type        = string
}

variable "subnet_name" {
  description = "The name of the subnet to attach the VM instance."
  type        = string
}

variable "boot_disk_size" {
  description = "The size of the boot disk in GB."
  type        = number
  default     = 20
}

variable "boot_disk_type" {
  description = "The type of the boot disk."
  type        = string
  default     = "pd-standard"
}

variable "enable_autoscaling" {
  description = "Enable or disable autoscaling for the VM instance."
  type        = bool
  default     = false
}



variable "preemptible" {
  description = "Use preemptible VM instances for cost savings."
  type        = bool
  default     = false
}