terraform {
  required_version = ">= 1.5"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }

  # Optional but recommended: store state in GCS so every GitHub run shares state
  # backend "gcs" {
  #   bucket = "your-terraform-state-bucket-name"
  #   prefix = "cloud-run/state"
  # }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Enable Cloud Run API
resource "google_project_service" "run_api" {
  service            = "run.googleapis.com"
  disable_on_destroy = false
}

# Deploy Cloud Run service (v2)
resource "google_cloud_run_v2_service" "app" {
  name     = var.service_name
  location = var.region
  ingress  = "INGRESS_TRAFFIC_ALL"

  template {
    containers {
      # Replace with your own Artifact Registry image later
      image = var.container_image
      ports {
        container_port = 8080
      }
    }
  }

  # Prevent Terraform from overwriting image tags if you update images separately later
  lifecycle {
    ignore_changes = [
      client,
      client_version,
    ]
  }

  depends_on = [google_project_service.run_api]
}

# Make the service publicly accessible
resource "google_cloud_run_v2_service_iam_member" "public_access" {
  project  = google_cloud_run_v2_service.app.project
  location = google_cloud_run_v2_service.app.location
  name     = google_cloud_run_v2_service.app.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}