output "cluster_name" {
  value = var.cloud == "gcp" ? (
    length(google_container_cluster.gke) > 0 ? google_container_cluster.gke[0].name : ""
    ) : (
    length(aws_eks_cluster.eks) > 0 ? aws_eks_cluster.eks[0].name : ""
  )
}
