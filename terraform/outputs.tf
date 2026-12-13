
output "vm_name" {
  description = "Compute Engine VM name"
  value       = google_compute_instance.main_vm.name
}

output "vm_external_ip" {
  description = "VM external IP address"
  value       = google_compute_instance.main_vm.network_interface[0].access_config[0].nat_ip
}

output "vpc_name" {
  description = "Custom VPC name"
  value       = google_compute_network.main_vpc.name
}

output "subnet_name" {
  description = "Custom subnet name"
  value       = google_compute_subnetwork.main_subnet.name
}

output "artifact_registry_repository" {
  description = "Artifact Registry repository name"
  value       = google_artifact_registry_repository.docker_repo.name
}

output "vm_service_account_email" {
  description = "VM service account email"
  value       = google_service_account.vm_service_account.email
}
