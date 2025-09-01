output "autoscaler_name" {
  value = google_compute_autoscaler.default.name
}
resource "google_compute_autoscaler" "default" {
  name    = var.autoscaler_name
  zone    = var.zone
  target  = google_compute_instance_group.default.id

  autoscaling_policy {
    min_replicas = var.min_replicas
    max_replicas = var.max_replicas

    cpu_utilization {
      target = var.cpu_target
    }

    load_balancing_utilization {
      target = var.load_balancing_target
    }
  }
}

resource "google_compute_instance_group" "default" {
  name        = var.instance_group_name
  zone        = var.zone
  instances   = var.instance_ids

  named_port {
    name = "http"
    port = 80
  }
}

output "autoscaler_id" {
  value = google_compute_autoscaler.default.id
}

output "instance_group_id" {
  value = google_compute_instance_group.default.id
}