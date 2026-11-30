terraform {
  backend "gcs" {
    bucket = "tf-state-tp-terraform-gke-alaine"
    prefix = "terraform/state"
  }
}
