output "http_firewall_rule_id" {
  value = google_compute_firewall.allow_http.id
}

output "https_firewall_rule_id" {
  value = google_compute_firewall.allow_https.id
}
resource "google_compute_firewall" "allow_http" {
  name    = var.firewall_rule_name
  network = var.network_name

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = var.allowed_ip_ranges
}

resource "google_compute_firewall" "allow_https" {
  name    = "${var.firewall_rule_name}-https"
  network = var.network_name

  allow {
    protocol = "tcp"
    ports    = ["443"]
  }

  source_ranges = var.allowed_ip_ranges
}

resource "google_compute_firewall" "allow_ssh" {
  name    = "${var.firewall_rule_name}-ssh"
  network = var.network_name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = var.allowed_ip_ranges
}