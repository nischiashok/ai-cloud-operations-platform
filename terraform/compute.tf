resource "google_compute_instance" "main_vm" {
  name         = "ai-cloud-vm"
  machine_type = "e2-small"
  zone         = var.zone

  tags = ["ai-cloud-vm"]

  service_account {
    email  = google_service_account.vm_service_account.email
    scopes = ["cloud-platform"]
  }

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 20
      type  = "pd-balanced"
    }
  }

  network_interface {
    network    = google_compute_network.main_vpc.id
    subnetwork = google_compute_subnetwork.main_subnet.id

    access_config {}
  }
}