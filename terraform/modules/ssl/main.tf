
resource "google_compute_target_https_proxy" "default" {
  name             = var.proxy_name
  # ssl_certificates = [google_compute_ssl_certificate.default.id] # Removido pois o recurso não existe mais
  url_map          = var.url_map_id
}

resource "google_compute_global_forwarding_rule" "default" {
  name                  = var.forwarding_rule_name
  target                = google_compute_target_https_proxy.default.id
  port_range            = "443"
  ip_address            = var.ip_address
  load_balancing_scheme = "EXTERNAL"
}


output "https_proxy_id" {
  value = google_compute_target_https_proxy.default.id
}

output "forwarding_rule_id" {
  value = google_compute_global_forwarding_rule.default.id
}