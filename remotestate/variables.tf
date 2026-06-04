variable "project_id" {
  description = "The GCP project ID to deploy resources into"
  type        = string
  default     = "advanced-terraform-497715"
}

variable "region" {
  description = "The GCP region to deploy resources into"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The GCP zone to deploy resources into"
  type        = string
  default     = "us-central1-a"
}
