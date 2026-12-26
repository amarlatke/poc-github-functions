variable "project_id" {
  description = "Your GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "asia-south1" # Mumbai (or us-central1)
}

variable "service_name" {
  description = "Cloud Run service name"
  type        = string
  default     = "my-simple-app"
}

variable "container_image" {
  description = "Container image URL"
  type        = string
  default     = "us-docker.pkg.dev/cloudrun/container/hello"
}