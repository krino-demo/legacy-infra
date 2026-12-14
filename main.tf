# Synthetic infrastructure with misconfigurations left in on purpose, for IaC scanners to find.
# It is never applied.

terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.0"
    }
  }
}

provider "google" {
  project = "example-legacy"
  region  = "us-central1"
}

# Anyone on the internet can read it, and it keeps no versions.
resource "google_storage_bucket" "exports" {
  name                        = "example-legacy-exports"
  location                    = "US"
  uniform_bucket_level_access = false
}

resource "google_storage_bucket_iam_member" "exports_public" {
  bucket = google_storage_bucket.exports.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

# SSH open to the whole internet.
resource "google_compute_firewall" "ssh" {
  name    = "allow-ssh"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}
