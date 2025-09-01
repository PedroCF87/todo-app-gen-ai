variable "logging_dataset" {
  description = "BigQuery dataset for log sink."
  type        = string
}

variable "notification_email" {
  description = "Email address for notification channel."
  type        = string
}
variable "project_id" {
  description = "The ID of the Google Cloud project."
  type        = string
}

variable "region" {
  description = "The region where monitoring resources will be created."
  type        = string
  default     = "us-central1"
}

variable "alert_email" {
  description = "Email address to receive alerts."
  type        = string
}

variable "log_sink_name" {
  description = "The name of the log sink for exporting logs."
  type        = string
  default     = "todo-app-log-sink"
}

variable "monitoring_service_account" {
  description = "Service account for monitoring and logging."
  type        = string
}

variable "notification_channel_id" {
  description = "The ID of the notification channel for alerts."
  type        = string
}

variable "logging_enabled" {
  description = "Enable logging for the application."
  type        = bool
  default     = true
}

variable "monitoring_enabled" {
  description = "Enable monitoring for the application."
  type        = bool
  default     = true
}