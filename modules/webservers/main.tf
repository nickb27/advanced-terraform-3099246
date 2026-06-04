provider "google" {
  zone    = var.zone
}

locals {
  prefix = var.prefix != "" ? "${var.prefix}-" : ""
}
resource "google_compute_instance" "web-instances" {
  for_each     = var.server_settings
  project      = var.project_id
  name         = "${local.prefix}${lower(each.key)}"
  machine_type = each.value.machine_type
  tags         = each.value.tags

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    # A default network is created for all GCP projects
    network    = var.network_interface.network
    subnetwork = var.network_interface.subnetwork
  }
}
