provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

resource "google_storage_bucket" "environment_buckets" {
  name     = "remotestate_${var.project_id}"
  location = var.region
  uniform_bucket_level_access = true
  versioning {
    enabled = true
  }
}
