# DASC31003


# Apex Hoops Manager

A pure client side basketball tournament bracket simulation and franchise tycoon built into a single static file.

## Core Features

* Sixteen team single elimination bracket with live seed tracking
* Tactical engine calculating pace, offensive efficiency, defensive stops, and roster fatigue
* Interactive match center featuring animated quarter by quarter live tickers and box scores
* Front office economy awarding cash for playoff advancement
* Facility upgrades including training camps, sports science recovery, and scouting reports
* Browser state persistence via localStorage across sessions and seasons

## Architecture

* Single file architecture containing markup, logic, and presentation in index.html
* Zero backend dependencies running entirely in browser memory
* CDN integrations via Tailwind CSS, Lucide icons, and Canvas Confetti

## Google Cloud Storage Deployment

1. Create a storage bucket configured for public website hosting.
2. Upload index.html to the bucket root:
`gcloud storage cp index.html gs://YOUR_BUCKET_NAME`
3. Assign Storage Object Viewer access to allUsers.
4. Set the default index page to index.html.

## Local Run

Launch index.html directly inside any modern web browser. No local development server or build step required.

## Multi-Cloud Terraform Architecture

This repository contains Infrastructure as Code configurations for deploying **Apex Hoops Manager** across three cloud providers.

### Repository Structure
* `index.html` and `app/`: Static web application source code.
* `terraform-azure/` (Deployed): Provisions an Azure Resource Group, App Service Plan, Linux Web App, Storage Account, Log Analytics Workspace, and Application Insights across `dev` and `prod` environments using `hashicorp/azurerm`. Deployed and verified under an Azure for Students subscription, then torn down via `terraform destroy` to preserve credits.
* `terraform-aws/` (Written Configuration): Mirrors the static hosting and monitoring architecture on AWS using `hashicorp/aws` (`aws_s3_bucket`, `aws_s3_bucket_website_configuration`, public read bucket policy, and `aws_cloudwatch_log_group`).
* `terraform-gcp/` (Written Configuration): Translates the static Google Cloud Storage hosting workflow into Terraform using `hashicorp/google` (`google_storage_bucket` with `index.html` routing, public `allUsers` viewer IAM binding, and `google_logging_project_sink`).

### Cross-Cloud Resource Mapping

| Layer | Azure (Deployed) | AWS (Written) | GCP (Written) |
| :--- | :--- | :--- | :--- |
| **Provider** | `hashicorp/azurerm` | `hashicorp/aws` | `hashicorp/google` |
| **Web Hosting** | `azurerm_linux_web_app` | `aws_s3_bucket_website_configuration` | `google_storage_bucket` |
| **Object Storage** | `azurerm_storage_account` | `aws_s3_bucket` | `google_storage_bucket` |
| **Monitoring** | `azurerm_application_insights` | `aws_cloudwatch_log_group` | `google_logging_project_sink` |

### AI Assistance and Notes
* Used Gemini to map the deployed Azure Terraform architecture into equivalent AWS and GCP configurations, troubleshoot Git branch divergence during repository setup, and structure repository documentation.
* Main deployment consideration: Because Apex Hoops Manager is a client-side application relying on browser `localStorage`, AWS and GCP configurations use static object storage hosting rather than container or database compute tiers.