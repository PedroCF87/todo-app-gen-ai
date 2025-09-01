output "vm_instance_id" {
  description = "The ID of the VM instance."
  value       = module.compute_instance.instance_id
}

output "vm_instance_public_ip" {
  description = "The public IP address of the VM instance."
  value       = module.compute_instance.public_ip
}

output "network_id" {
  description = "The ID of the created network."
  value       = module.network.network_id
}

output "subnet_ids" {
  description = "The IDs of the created subnets."
  value       = module.network.subnet_ids
}

output "firewall_rule_id" {
  description = "The ID of the created firewall rule."
  value       = module.firewall.firewall_rule_id
}

output "storage_bucket_name" {
  description = "The name of the Cloud Storage bucket for backups."
  value       = module.storage.bucket_name
}

output "iam_roles" {
  description = "The IAM roles assigned to the service account."
  value       = module.iam.roles
}

output "ssl_certificate_id" {
  description = "The ID of the SSL certificate."
  value       = module.ssl.certificate_id
}

output "monitoring_alert_policy_id" {
  description = "The ID of the monitoring alert policy."
  value       = module.monitoring.alert_policy_id
}

output "autoscaler_id" {
  description = "The ID of the autoscaler."
  value       = module.autoscaler.autoscaler_id
}