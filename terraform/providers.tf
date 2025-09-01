
provider "google" {
  credentials = file("${path.module}/your-service-account.json")
  project     = var.project_id
  region      = var.region
  zone        = var.zone
}

provider "google-beta" {
  credentials = file("${path.module}/your-service-account.json")
  project     = var.project_id
  region      = var.region
  zone        = var.zone
}