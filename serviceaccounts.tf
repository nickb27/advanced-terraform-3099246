module "service_accounts" {
  source     = "terraform-google-modules/service-accounts/google"
  project_id = var.project_id
  prefix     = "viewer-sa"
  names      = [for s in var.environment_list : lower(s)]
  project_roles = [
    "${var.project_id}=>roles/viewer",
    "${var.project_id}=>roles/storage.objectViewer",
  ]
}
