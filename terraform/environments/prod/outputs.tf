
output "instance_id" {
  description = "The ID of the created VM instance."
  value       = module.compute_instance.instance_id
}

output "instance_name" {
  description = "The name of the created VM instance."
  value       = module.compute_instance.instance_name
}

output "instance_public_ip" {
  description = "The public IP address of the created VM instance."
  value       = module.compute_instance.instance_public_ip
}

output "instance_zone" {
  description = "The zone where the VM instance is located."
  value       = module.compute_instance.instance_zone
}

output "network_id" {
  description = "The ID of the VPC network."
  value       = module.network.network_id
}

output "subnet_id" {
  description = "The ID of the subnet."
  value       = module.network.subnet_id
}

output "http_firewall_rule_id" {
  description = "The ID of the HTTP firewall rule."
  value       = module.firewall.http_firewall_rule_id
}

output "https_firewall_rule_id" {
  description = "The ID of the HTTPS firewall rule."
  value       = module.firewall.https_firewall_rule_id
}

output "bucket_name" {
  description = "The name of the storage bucket."
  value       = module.storage.bucket_name
}

output "bucket_location" {
  description = "The location of the storage bucket."
  value       = module.storage.bucket_location
}

output "iam_roles" {
  description = "The IAM roles created for the project."
  value       = module.iam.iam_roles
}

output "iam_members" {
  description = "The IAM members associated with the roles."
  value       = module.iam.iam_members
}

output "service_account_email" {
  description = "The email of the service account created for the application."
  value       = module.iam.service_account_email
}

output "ssl_certificate_id" {
  description = "The ID of the SSL certificate."
  value       = module.ssl.ssl_certificate_id
}

output "ssl_certificate_name" {
  description = "The name of the SSL certificate."
  value       = module.ssl.ssl_certificate_name
}

output "ssl_certificate_self_link" {
  description = "The self link of the SSL certificate."
  value       = module.ssl.ssl_certificate_self_link
}

output "http_error_alert_id" {
  description = "The ID of the HTTP error alert policy."
  value       = module.monitoring.http_error_alert_id
}

output "http_error_alert_display_name" {
  description = "The display name of the HTTP error alert policy."
  value       = module.monitoring.http_error_alert_display_name
}

output "notification_channel_id" {
  description = "The ID of the notification channel."
  value       = module.monitoring.notification_channel_id
}

output "autoscaler_id" {
  description = "The ID of the autoscaler."
  value       = module.autoscaler.autoscaler_id
}

output "autoscaler_name" {
  description = "The name of the autoscaler."
  value       = module.autoscaler.autoscaler_name
}