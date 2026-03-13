terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = "frankfurt-school-2026"  # ⚠️ Replace with your actual project ID
  region  = "us-west1"
}

resource "google_storage_bucket" "mybucket" {
  name     = "iac-bucket-test-frankfurt-school-2026" # ⚠️ Ensure globally unique
  location = "us-west1"
}

output "bucket_name" {
  value = google_storage_bucket.mybucket.name
}
