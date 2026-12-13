# Provisions a managed Kubernetes cluster on the selected cloud.
# Providers (google / aws) are configured by the root module.
# Resources are gated by var.cloud so one module serves both clouds.

# ---------- GKE ----------
resource "google_container_cluster" "gke" {
  count              = var.cloud == "gcp" ? 1 : 0
  name               = "model-serve"
  location           = var.region
  initial_node_count = var.node_count

  node_config {
    machine_type = var.machine_type
    oauth_scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }
}

# ---------- EKS (control plane + managed node group) ----------
# Requires an existing VPC/subnets and IAM roles; passed in from the root.
resource "aws_eks_cluster" "eks" {
  count    = var.cloud == "aws" ? 1 : 0
  name     = "model-serve"
  role_arn = var.eks_role_arn

  vpc_config {
    subnet_ids = var.subnet_ids
  }
}

resource "aws_eks_node_group" "ng" {
  count           = var.cloud == "aws" ? 1 : 0
  cluster_name    = aws_eks_cluster.eks[0].name
  node_group_name = "model-serve-ng"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.subnet_ids

  scaling_config {
    desired_size = var.node_count
    min_size     = 2
    max_size     = 6
  }
}
