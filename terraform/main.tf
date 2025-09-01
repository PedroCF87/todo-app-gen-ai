provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

module "network" {
  source      = "./modules/network"
  network_name = var.network_name
  subnet_name  = var.subnet_name
  subnet_cidr  = var.subnet_cidr
}

module "firewall" {
  allowed_ips         = var.allowed_ips
  source              = "./modules/firewall"
  firewall_rule_name  = var.firewall_rule_name
  network_name        = module.network.network_id
  allowed_ip_ranges   = var.allowed_ips
}

module "storage" {
  source      = "./modules/storage"
  bucket_name = var.bucket_name
}

module "iam" {
  service_account_email = module.iam.service_account_email
  source                        = "./modules/iam"
  project_id                    = var.project_id
  iam_roles                     = var.iam_roles
  service_account_name          = var.service_account_name
  user_email                    = var.user_email
  service_account_display_name  = var.service_account_display_name
}

module "ssl" {
  certificate_name      = var.ssl_certificate_name
  certificate_description = ""
  private_key_path      = ""
  certificate_path      = ""
  proxy_name            = "dev-https-proxy"
  url_map_id            = "dummy-url-map"
  forwarding_rule_name  = "dev-https-forwarding-rule"
  ip_address            = "0.0.0.0"
  source                = "./modules/ssl"
  domain_name           = var.domain_name
  ssl_certificate_name  = var.ssl_certificate_name
  ssl_private_key       = var.ssl_private_key
  ssl_certificate       = var.ssl_certificate
}

module "compute_instance" {
  source         = "./modules/compute_instance"
  instance_name  = var.instance_name
  machine_type   = var.machine_type
  zone           = var.zone
  network        = module.network.network_id
  subnetwork     = module.network.subnetwork_self_link
  service_account_email = module.iam.service_account_email
}

module "autoscaler" {
  min_replicas        = var.min_instances
  max_replicas        = var.max_instances
  cpu_target          = var.target_cpu_utilization
  autoscaler_name     = "autoscaler-dev"
  source                = "./modules/autoscaler"
  instance_group_name   = module.compute_instance.instance_group_name
  min_instances         = var.min_instances
  max_instances         = var.max_instances
  target_cpu_utilization = var.target_cpu_utilization
  zone                  = var.zone
}

module "monitoring" {
  notification_email  = var.alert_email
  logging_dataset     = "todo_logs_dataset"
  source                    = "./modules/monitoring"
  project_id                = var.project_id
  alert_email               = var.alert_email
  monitoring_service_account = var.monitoring_service_account
  notification_channel_id   = var.notification_channel_id
}

output "instance_ip" {
  value = module.compute_instance.instance_ip
}
output "bucket_name" {
  value = module.storage.bucket_name
}
output "network_id" {
  value = module.network.network_id
}