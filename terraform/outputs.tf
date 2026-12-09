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