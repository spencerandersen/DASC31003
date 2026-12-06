output "gcs_bucket_name" {
  description = "Name of the Cloud Storage static website bucket"
  value       = google_storage_bucket.webapp.name
}

output "website_url" {
  description = "Public HTTPS URL for the static web app"
  value       = "https://storage.googleapis.com/${google_storage_bucket.webapp.name}/index.html"
}

output "logging_sink_name" {
  description = "Cloud Logging sink name"
  value       = google_logging_project_sink.webapp.name
}
