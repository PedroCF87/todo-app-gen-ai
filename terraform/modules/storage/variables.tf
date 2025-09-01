variable "bucket_permissions" {
  description = "Permissions for the storage bucket."
  type        = map(object({
    role   = string
    member = string
  }))
  default     = {}
}

variable "backup_source" {
  description = "Source file for storage bucket backup."
  type        = string
  default     = ""
}
variable "labels" {
  description = "Labels to apply to the storage bucket."
  type        = map(string)
  default     = {}
}
variable "bucket_name" {
  description = "The name of the Cloud Storage bucket."
  type        = string
}

variable "location" {
  description = "The location where the Cloud Storage bucket will be created."
  type        = string
  default     = "US"
}

variable "versioning_enabled" {
  description = "Enable versioning for the Cloud Storage bucket."
  type        = bool
  default     = false
}

variable "lifecycle_rule" {
  description = "Lifecycle rules for the Cloud Storage bucket."
  type        = list(object({
    action = object({
      type = string
    })
    condition = object({
      age = number
    })
  }))
  default = []
}