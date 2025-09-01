variable "autoscaler_name" {
  description = "Name for the autoscaler."
  type        = string
}

variable "min_replicas" {
  description = "Minimum number of instances."
  type        = number
}

variable "max_replicas" {
  description = "Maximum number of instances."
  type        = number
}

variable "cpu_target" {
  description = "Target CPU utilization."
  type        = number
}

variable "load_balancing_target" {
  description = "Target for load balancing utilization."
  type        = number
  default     = 0
}

variable "instance_ids" {
  description = "List of instance IDs for the instance group."
  type        = list(string)
  default     = []
}
variable "instance_group_name" {
  description = "The name of the instance group for auto-scaling."
  type        = string
}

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

variable "zone" {
  description = "The zone where the instance group will be created."
  type        = string
}