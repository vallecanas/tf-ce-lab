resource "google_compute_instance" "vm" {
  name         = var.instance_name
  project      = var.project_id
  machine_type = var.machine_type
  zone         = var.zone

  allow_stopping_for_update = true 

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network    = var.network_link
    subnetwork = var.subnet_link
    # Leaving access_config empty creates a private VM (No External IP)
  }
}
