resource "google_compute_firewall" "allow_iap_ssh" {
  name    = "allow-iap-ssh"
  network = google_compute_network.main_vpc.name

  direction = "INGRESS"

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["35.235.240.0/20"]

  target_tags = ["ai-cloud-vm"]
}

resource "google_compute_firewall" "allow_fastapi" {
  name    = "allow-fastapi"
  network = google_compute_network.main_vpc.name

  direction = "INGRESS"

  allow {
    protocol = "tcp"
    ports    = ["8000"]
  }

  source_ranges = ["0.0.0.0/0"]

  target_tags = ["ai-cloud-vm"]
}