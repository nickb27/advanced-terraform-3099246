output "subnet-gateway" {
  value = google_compute_subnetwork.subnet-at-1.gateway_address
}

  output "webserver-ips" {
    value = module.webservers.webserver-ips
  }

output "db-private-ip" {
  value = google_compute_instance.mysqldb.network_interface[0].network_ip
}
