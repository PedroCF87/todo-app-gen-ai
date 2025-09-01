# Infrastructure & Deployment Documentation

## Terraform Infrastructure Overview
- Modular resources: Compute, Network, Firewall, SSL, IAM, Storage
- Example outputs:
  - `vm_instance_id`, `vm_instance_public_ip`, `network_id`, `firewall_rule_id`, `ssl_certificate_id`

### Example: Compute Instance Module
```hcl
resource "google_compute_instance" "default" {
  name         = var.instance_name
  machine_type = var.machine_type
  zone         = var.zone
  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
    }
  }
  network_interface {
    subnetwork = var.subnetwork
    access_config {}
  }
}
```

## Google Cloud Deployment
1. `terraform init && terraform apply` to provision resources
2. Use Ansible to configure VM (Node.js, Nginx, PM2, Ops Agent)
3. Deploy app via CI/CD or manual script

### Troubleshooting
- Check GCP IAM permissions
- Ensure SSH keys are set up for Ansible
- Use `gcloud compute ssh` for manual access

## Cloudflare Tunnel
- Used to securely expose GCP VM to the public internet
- Configure with `cloudflared tunnel create` and `cloudflared tunnel route dns`

## Environment Variables & Secrets
- Store secrets in GCP Secret Manager or `.env` (never commit to VCS)
- Example:
```
NEXT_PUBLIC_FIREBASE_API_KEY=...
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=...
```

## Monitoring & Maintenance
- Google Ops Agent for logs/metrics
- Regular backups via GCP Storage
- Set up alerting for errors and downtime
