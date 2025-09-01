resource "google_storage_bucket" "todo_app_bucket" {
  name     = var.bucket_name
  location = var.location

  versioning {
    enabled = true
  }

  lifecycle {
    prevent_destroy = true
  }

  labels = var.labels
}

resource "google_storage_bucket_iam_member" "bucket_member" {
  for_each = var.bucket_permissions

  bucket = google_storage_bucket.todo_app_bucket.name
  role   = each.value.role
  member = each.value.member
}


output "bucket_name" {
  value = google_storage_bucket.todo_app_bucket.name
}

output "bucket_location" {
  value = google_storage_bucket.todo_app_bucket.location
}