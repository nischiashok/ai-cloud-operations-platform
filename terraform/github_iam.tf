
resource "google_service_account" "github_actions" {
  account_id   = "github-actions-deployer"
  display_name = "GitHub Actions Deployer"
  description  = "Service account used by GitHub Actions for CI/CD"
}

resource "google_project_iam_custom_role" "github_vm_ssh" {
  role_id     = "githubVmSsh"
  title       = "GitHub VM SSH Access"
  description = "Permissions required for GitHub Actions to connect to the VM through IAP"

  permissions = [
    "compute.instances.get",
    "compute.instances.list",
    "compute.instances.setMetadata",
    "compute.projects.get",
    "compute.projects.setCommonInstanceMetadata",
    "compute.globalOperations.get"
  ]

  stage = "GA"
}

resource "google_project_iam_member" "github_vm_ssh" {
  project = var.project_id
  role    = google_project_iam_custom_role.github_vm_ssh.name
  member  = "serviceAccount:${google_service_account.github_actions.email}"
}

resource "google_project_iam_member" "github_iap_tunnel" {
  project = var.project_id
  role    = "roles/iap.tunnelResourceAccessor"
  member  = "serviceAccount:${google_service_account.github_actions.email}"
}

resource "google_service_account_iam_member" "github_wif_user" {
  service_account_id = google_service_account.github_actions.name
  role               = "roles/iam.workloadIdentityUser"

  member = "principalSet://iam.googleapis.com/projects/40486277875/locations/global/workloadIdentityPools/github-pool/attribute.repository/nischiashok/ai-cloud-operations-platform"
  depends_on = [
    google_iam_workload_identity_pool_provider.github_provider
  ]
}

resource "google_service_account_iam_member" "github_vm_service_account_user" {
  service_account_id = google_service_account.vm_service_account.name
  role               = "roles/iam.serviceAccountUser"
  member             = "serviceAccount:${google_service_account.github_actions.email}"
}
