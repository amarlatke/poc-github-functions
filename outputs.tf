output "service_url" {
  description = "Live URL of the Cloud Run service"
  value       = google_cloud_run_v2_service.app.uri
}