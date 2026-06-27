# 1. PROVIDER & IMPERSONATION
provider "google" {
  impersonate_service_account = "terraform-runner@vallecanas-dev.iam.gserviceaccount.com"
}

# 2. CALL THE NETWORK MODULE
module "my_custom_network" {
  source       = "./modules/network"
  project_id   = "vallecanas-dev"
  region       = "us-central1"
  network_name = "ce-lab-vpc"
  subnet_cidr  = "10.10.0.0/24"
}

# 3. CALL THE COMPUTE MODULE
module "my_custom_vm" {
  source        = "./modules/compute"
  project_id    = "vallecanas-dev"
  zone          = "us-central1-a"
  instance_name = "ce-lab-vm"
  
  # Notice how we pull the outputs from the network module above!
  # This creates an automatic dependency. Terraform knows it MUST build the network first.
  network_link  = module.my_custom_network.network_self_link
  subnet_link   = module.my_custom_network.subnet_self_link
}

# Remote State with GCS
terraform {
  backend "gcs" {
    bucket  = "tfstate-bucket-vallecanas-dev"
    prefix  = "networking-module/state"
  }
}