
variable "instance_tags" {
  description = "A list of tags to apply to the VM instance."
  type        = list(string)
  default     = []
}

variable "use_preemptible" {
  description = "Whether to use preemptible instances."
  type        = bool
  default     = false
}
variable "instance_name" {
  description = "The name of the VM instance."
  type        = string
}

variable "machine_type" {
  description = "The type of machine to use for the VM instance."
  type        = string
  default     = "e2-medium"  # Optimal for Node.js applications
}

variable "zone" {
  description = "The zone in which to create the VM instance."
  type        = string
  default     = "us-central1-a"  # Change as needed
}

variable "boot_disk_size" {
  description = "The size of the boot disk in GB."
  type        = number
  default     = 20  # Minimum size for a Node.js application
}

variable "boot_disk_type" {
  description = "The type of the boot disk."
  type        = string
  default     = "pd-standard"  # Standard persistent disk
}

variable "network" {
  description = "The name of the network to attach the VM instance."
  type        = string
}

variable "subnetwork" {
  description = "The name of the subnetwork to attach the VM instance."
  type        = string
}

variable "service_account_email" {
  description = "The email of the service account to attach to the VM instance."
  type        = string
}

variable "tags" {
  description = "A list of tags to apply to the VM instance."
  type        = list(string)
  default     = []
}