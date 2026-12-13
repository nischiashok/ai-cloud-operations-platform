resource "google_artifact_registry_repository" "docker_repo" {
  location      = var.region
  repository_id = "ai-cloud-images"
  description   = "Docker images for Cloud Operations Platform"
  format        = "DOCKER"
}

resource "google_artifact_registry_repository_iam_member" "github_writer" {
  project    = var.project_id
  location   = google_artifact_registry_repository.docker_repo.location
  repository = google_artifact_registry_repository.docker_repo.name

  role   = "roles/artifactregistry.writer"
  member = "serviceAccount:${google_service_account.github_actions.email}"
}
resource "google_artifact_registry_repository_iam_member" "vm_reader" {
  project    = var.project_id
  location   = google_artifact_registry_repository.docker_repo.location
  repository = google_artifact_registry_repository.docker_repo.name

  role   = "roles/artifactregistry.reader"
  member = "serviceAccount:${google_service_account.vm_service_account.email}"
}