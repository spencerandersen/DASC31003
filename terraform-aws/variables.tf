variable "project_name" {
  description = "Short prefix used when naming AWS resources"
  type        = string
  default     = "apexhoops"
}

variable "environment" {
  description = "Deployment environment (dev or prod)"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region for hosting resources"
  type        = string
  default     = "us-east-1"
}
