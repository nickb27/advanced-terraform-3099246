variable "project_id" {
  description = "The GCP project ID to deploy resources into"
  type        = string
}

variable "server_settings" {
  description = "A map of environment names to instance settings"
  type        = map(object({
    machine_type = string
    tags         = list(string)
  }))
}

variable "prefix" {
  description = "A prefix to use for resource names"
  type        = string
  default     = "web"
}

variable "region" {
  description = "The GCP region to deploy resources into"
  type        = string
}

variable "zone" {
  description = "The GCP zone to deploy resources into"
  type        = string
}

variable "network_interface" {
  description = "The network interface configuration for the instances"
  type        = object({
    network    = string
    subnetwork = string
  })
}
