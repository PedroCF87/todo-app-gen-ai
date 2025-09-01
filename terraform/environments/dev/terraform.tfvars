project_id = "your-gcp-project"
zone = "us-central1-a"

network_name = "dev-network"
subnet_cidr = "10.0.1.0/24"

instance_name = "your-instance-name"
machine_type = "e2-micro"
boot_disk_size = 20

firewall_rule_name = "allow-http"
allowed_ips = ["0.0.0.0/0"]


ssl_certificate_name = "dev-todo-ssl-cert"
domain_name = "dev.example.com"
ssl_private_key = ""
ssl_certificate = ""

alert_email = "your-email@example.com"
monitoring_service_account = ""
notification_channel_id = ""


service_account_name = "dev-todo-sa"
user_email = "your-email@example.com"
service_account_display_name = "Dev Todo Service Account"
iam_roles = ["roles/storage.objectAdmin", "roles/logging.logWriter"]

# tags variable removed because it is not expected here