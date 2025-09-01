provider "google" {
  project     = var.project_id
  region      = var.region
  # credentials = file("../your-service-account.json") # Descomente e ajuste o caminho se usar credencial JSON
}

terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0.0"
    }
  }
}
