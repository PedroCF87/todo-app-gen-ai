output "instance_public_ip" {
  value = google_compute_instance.default.network_interface[0].access_config[0].nat_ip
}

output "instance_zone" {
  value = google_compute_instance.default.zone
}
output "instance_id" {
  value = google_compute_instance.default.id
}

output "instance_ip" {
  value = google_compute_instance.default.network_interface[0].access_config[0].nat_ip
}

output "instance_name" {
  value = google_compute_instance.default.name
}

output "instance_group_name" {
  value = google_compute_instance.default.name
}
resource "google_compute_instance" "default" {
  name         = var.instance_name
  machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
  image = "ubuntu-os-cloud/ubuntu-2204-lts"  # Ubuntu 22.04 LTS para produção
    }
  }

  network_interface {
    subnetwork = var.subnetwork
    access_config {
      // Allocate a one-to-one NAT IP to the instance
    }
  }

  # metadata_startup_script = file("../../../scripts/startup.sh")  # Script removido para evitar erro

  tags = var.instance_tags

  service_account {
    email  = var.service_account_email
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]  # Adjust scopes as necessary
  }

  metadata = {
    ssh-keys = "your-username:ssh-rsa YOUR_SSH_PUBLIC_KEY_HERE your-username@your-hostname"
  }
}

# Optional: Add preemptible instances for cost savings
resource "google_compute_instance" "preemptible" {
  count        = var.use_preemptible ? 1 : 0
  name         = "${var.instance_name}-preemptible"
  machine_type = var.machine_type
  zone         = var.zone
  scheduling {
    preemptible = true
  }

  boot_disk {
    initialize_params {
  image = "ubuntu-os-cloud/ubuntu-2204-lts"
    }
  }

  network_interface {
    subnetwork = var.subnetwork
    access_config {}
  }

  # metadata_startup_script = file("../../../scripts/startup.sh")

  tags = var.instance_tags

  service_account {
    email  = var.service_account_email
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }
}