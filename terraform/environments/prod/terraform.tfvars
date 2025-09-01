project_id = "your-gcp-project"
zone = "us-central1-a"

network_name = "prod-network"
subnet_name = "prod-subnet"
subnet_cidr = "10.0.0.0/24"

instance_name = "prod-todo-instance"
machine_type = "e2-medium"

firewall_rule_name = "prod-firewall"
allowed_ips = ["0.0.0.0/0"]

bucket_name = "prod-todo-backups"

ssl_certificate_name = "prod-todo-ssl-cert"
domain_name = "prod.example.com"
ssl_private_key = ""
ssl_certificate = ""

alert_email = "your-email@example.com"
monitoring_service_account = ""
notification_channel_id = ""

service_account_name = "prod-todo-sa"
user_email = "prod@example.com"
service_account_display_name = "Prod Todo Service Account"
iam_roles = ["roles/storage.objectAdmin", "roles/logging.logWriter"]

target_cpu_utilization = 0.6