variable "service_account_email" {
  description = "The email of the service account."
  type        = string
}
variable "iam_roles" {
  description = "List of IAM roles to be assigned to the service account."
  type        = list(string)
}

variable "service_account_name" {
  description = "The name of the service account to create."
  type        = string
}

variable "project_id" {
  description = "The ID of the Google Cloud project."
  type        = string
}

variable "location" {
  description = "The location for the service account."
  type        = string
  default     = "global"
}

variable "user_email" {
  description = "Email of the user or group to grant roles to."
  type        = string
}

variable "service_account_display_name" {
  description = "Display name for the service account."
  type        = string
}