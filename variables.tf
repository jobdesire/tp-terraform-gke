variable "project_id" {
  type        = string
  description = "ID du projet GCP"
  default     = "tp-terraform-gke"
}

variable "region" {
  type        = string
  description = "Région GCP"
  default     = "europe-west1"
}

variable "zone" {
  type        = string
  description = "Zone GCP pour le cluster GKE"
  default     = "europe-west1-b"
}

variable "cluster_name" {
  type        = string
  description = "Nom du cluster GKE"
  default     = "java-gke-cluster"
}
