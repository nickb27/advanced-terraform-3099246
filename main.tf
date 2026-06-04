### PROVIDER
provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

### COMPUTE
## NGINX PROXY
resource "google_compute_instance" "nginx_instance" {
  name         = "nginx-proxy"
  machine_type = var.environment_machine_type[var.target_environment]
  tags         = var.compute-source-tags

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network    = data.google_compute_network.default.self_link
    subnetwork = google_compute_subnetwork.subnet-at-1.self_link
    access_config {

    }
  }
}

module "webservers" {
  source = "./modules/webservers"
  project_id = var.project_id
  server_settings = var.environment_instance_settings
  region = var.region
  zone = var.zone
  network_interface = {
    network = data.google_compute_network.default.self_link
    subnetwork = google_compute_subnetwork.subnet-at-1.self_link
  }
}

## WEBSERVERS-MAP
resource "google_compute_instance" "web-map-instances" {
  for_each     = var.environment_instance_settings
  name         = "${lower(each.key)}-web"
  machine_type = each.value.machine_type
  tags         = each.value.tags

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network    = data.google_compute_network.default.self_link
    subnetwork = google_compute_subnetwork.subnet-at-1.self_link
  }
}

## DB
resource "google_compute_instance" "mysqldb" {
  name         = "mysqldb"
  machine_type = "f1-micro"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network    = data.google_compute_network.default.self_link
    subnetwork = google_compute_subnetwork.subnet-at-1.self_link
  }
}
