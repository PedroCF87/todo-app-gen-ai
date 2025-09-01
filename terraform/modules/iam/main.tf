resource "google_service_account" "default" {
  account_id   = var.service_account_name
  display_name = var.service_account_display_name
}
output "iam_roles" {
  value = [
    google_project_iam_member.compute_instance_role.role,
    google_project_iam_member.storage_admin_role.role,
    google_project_iam_member.logging_writer_role.role,
    google_project_iam_member.monitoring_viewer_role.role,
    google_project_iam_member.network_admin_role.role,
    google_project_iam_member.service_account_user_role.role
  ]
}

output "iam_members" {
  value = [
    google_project_iam_member.compute_instance_role.member,
    google_project_iam_member.storage_admin_role.member,
    google_project_iam_member.logging_writer_role.member,
    google_project_iam_member.monitoring_viewer_role.member,
    google_project_iam_member.network_admin_role.member,
    google_project_iam_member.service_account_user_role.member
  ]
}
resource "google_project_iam_member" "compute_instance_role" {
  project = var.project_id
  role    = "roles/compute.instanceAdmin.v1"
  member  = "serviceAccount:${google_service_account.default.email}"
}

resource "google_project_iam_member" "storage_admin_role" {
  project = var.project_id
  role    = "roles/storage.admin"
  member  = "serviceAccount:${google_service_account.default.email}"
}

resource "google_project_iam_member" "logging_writer_role" {
  project = var.project_id
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.default.email}"
}

resource "google_project_iam_member" "monitoring_viewer_role" {
  project = var.project_id
  role    = "roles/monitoring.viewer"
  member  = "serviceAccount:${google_service_account.default.email}"
}

resource "google_project_iam_member" "network_admin_role" {
  project = var.project_id
  role    = "roles/compute.networkAdmin"
  member  = "serviceAccount:${google_service_account.default.email}"
}

resource "google_project_iam_member" "service_account_user_role" {
  project = var.project_id
  role    = "roles/iam.serviceAccountUser"
  member  = "user:${var.user_email}"
}

output "service_account_email" {
  value = google_service_account.default.email
}

output "project_id" {
  value = var.project_id
}