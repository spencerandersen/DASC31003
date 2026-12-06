resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

resource "google_storage_bucket" "webapp" {
  name                        = "${var.project_name}-${var.environment}-${random_string.suffix.result}"
  location                    = "US"
  force_destroy               = true
  uniform_bucket_level_access = true

  website {
    main_page_suffix = "index.html"
    not_found_page   = "index.html"
  }

  labels = {
    project     = var.project_name
    environment = var.environment
  }
}

resource "google_storage_bucket_iam_member" "public_read" {
  bucket = google_storage_bucket.webapp.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

resource "google_logging_project_sink" "webapp" {
  name        = "${var.project_name}-${var.environment}-sink"
  destination = "storage.googleapis.com/${google_storage_bucket.webapp.name}"
  filter      = "resource.type=\"gcs_bucket\" AND resource.labels.bucket_name=\"${google_storage_bucket.webapp.name}\""
}
