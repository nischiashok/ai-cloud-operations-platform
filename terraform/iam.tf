resource "google_service_account" "vm_service_account" {
  account_id   = "cloud-operations-vm"
  display_name = "Cloud Operations VM Service Account"
  description  = "Service account used by the Cloud Operations Platform VM"
}