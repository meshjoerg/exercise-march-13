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

  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  labels = {
    environment = "student-lab"
    managed_by  = "terraform"
  }

}

output "bucket_name" {
  value = google_storage_bucket.mybucket.name
}
