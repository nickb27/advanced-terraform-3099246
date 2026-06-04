### NETWORK
data "google_compute_network" "default" {
  name = "default"
}

## SUBNET
resource "google_compute_subnetwork" "subnet-at-1" {
  name                     = var.subnet_name
  ip_cidr_range            = var.subnet_cidr
  network                  = data.google_compute_network.default.self_link
  region                   = var.region
  private_ip_google_access = var.private_google_access
}

resource "google_compute_firewall" "default-at" {
  name    = "test-firewall-at"
  network = data.google_compute_network.default.self_link

  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
    ports    = ["80", "8080", "1000-2000", "22"]
  }

  source_tags = ["web"]
}
