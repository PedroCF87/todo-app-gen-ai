module "network" {
  source       = "../../modules/network"
  network_name = var.network_name
  subnet_name  = var.subnet_name
  subnet_cidr  = var.subnet_cidr
}

module "firewall" {
  source              = "../../modules/firewall"
  firewall_rule_name  = var.firewall_rule_name
  allowed_ips         = var.allowed_ips
  allowed_ip_ranges   = var.allowed_ips
  network_name        = module.network.network_id
}

module "compute_instance" {
  source         = "../../modules/compute_instance"
  instance_name  = var.instance_name
  machine_type   = var.machine_type
  zone           = var.zone
  network        = module.network.network_id
  subnetwork     = module.network.subnetwork_self_link
  service_account_email = module.iam.service_account_email
}

module "storage" {
  source      = "../../modules/storage"
  bucket_name = var.storage_bucket_name
}

module "iam" {
  source                        = "../../modules/iam"
  project_id                    = var.project_id
  service_account_name          = var.service_account_name
  user_email                    = var.user_email
  service_account_display_name  = var.service_account_display_name
  iam_roles                     = var.iam_roles
  service_account_email         = var.user_email
}


module "monitoring" {
  source                    = "../../modules/monitoring"
  project_id                = var.project_id
  alert_email               = var.alert_email
  monitoring_service_account = var.monitoring_service_account
  notification_channel_id   = var.notification_channel_id
  notification_email        = var.alert_email
  logging_dataset           = "todo_logs_dataset"
}


output "network_id" {
  value = module.network.network_id
}
output "subnetwork_id" {
  value = module.network.subnetwork_id
}
output "instance_id" {
  value = module.compute_instance.instance_id
}
output "instance_ip" {
  value = module.compute_instance.instance_ip
}
output "bucket_name" {
  value = module.storage.bucket_name
}