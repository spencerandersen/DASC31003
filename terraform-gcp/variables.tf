variable "gcp_project_id" {
  description = "Google Cloud project ID"
  type        = string
  default     = "apex-hoops-manager"
}

variable "project_name" {
  description = "Short prefix used when naming GCP resources"
  type        = string
  default     = "apexhoops"
}

variable "environment" {
  description = "Deployment environment (dev or prod)"
  type        = string
  default     = "dev"
}

variable "gcp_region" {
  description = "GCP region for hosting resources"
  type        = string
  default     = "us-central1"
}
