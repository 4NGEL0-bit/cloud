terraform {
  required_version = ">= 1.5"
  required_providers {
    google = { source = "hashicorp/google", version = "~> 5.0" }
    aws    = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}

provider "google" {
  project = var.gcp_project
  region  = var.region
}

provider "aws" {
  region = var.region
}

# One module, applied once per cloud with -var="cloud=gcp|aws".
module "cluster" {
  source       = "./modules/k8s-cluster"
  cloud        = var.cloud
  region       = var.region
  node_count   = 3
  machine_type = var.machine_type

  # AWS-only inputs (ignored for GCP). See README for how to supply these.
  eks_role_arn  = var.eks_role_arn
  node_role_arn = var.node_role_arn
  subnet_ids    = var.subnet_ids
}

output "cluster_name" {
  value = module.cluster.cluster_name
}
