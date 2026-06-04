### VARIABLES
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

variable "subnet_name" {
  description = "The name of the subnet to deploy resources into"
  type        = string
  default     = "subnet-at-1"
}

variable "subnet_cidr" {
  description = "The CIDR range for the subnet"
  type        = string
  default     = "10.126.0.0/20"
}

variable "private_google_access" {
  description = "Whether to enable private Google access for the subnet"
  type        = bool
  default     = true
}

variable "firewall_ports" {
  description = "The ports to allow in the firewall"
  type        = list
  default     = ["80", "8080", "1000-2000", "22"]
}

variable "compute-source-tags" {
  description = "The source tags to apply to the firewall rule"
  type        = list
  default     = ["web"]
}

variable "target_environment" {
  description = "The target environment for the deployment (e.g., dev, staging, prod)"
  type        = string
  default     = "DEV"
}

variable "environment_list" {
  description = "A list of valid environments for deployment"
  type        = list(string)
  default     = ["DEV", "QA", "STAGE", "PROD"]
}

variable environment_map {
  description = "A mapping of environment names to their corresponding configurations"
  type        = map(string)
  default     = {
    "DEV" = "dev",
    "QA"  = "qa",
    "STAGE" = "stage",
    "PROD" = "prod"
  }
}

variable "environment_machine_type" {
  type = map(string)
  default = {
    "DEV" = "f1-micro",
    "QA"  = "e2-micro",
    "STAGE" = "e2-micro",
    "PROD" = "e2-medium"
  }
}

variable "environment_instance_settings" {
  type = map(object({
    machine_type = string
    tags = list(string)
  }))
  default = {
    "DEV" = {
      machine_type = "f1-micro",
      tags = ["dev"]

    },
    "QA"  = {
      machine_type = "e2-micro",
      tags = ["qa"]
    },
    "STAGE" = {
      machine_type = "e2-micro",
      tags = ["stage"]
    },
    "PROD" = {
      machine_type = "e2-medium",
      tags = ["prod"]
    }
  }
}
