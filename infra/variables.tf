variable "cloud" {
  description = "Target cloud for this apply: gcp or aws."
  type        = string
  validation {
    condition     = contains(["gcp", "aws"], var.cloud)
    error_message = "cloud must be 'gcp' or 'aws'."
  }
}

variable "region" {
  description = "Cloud region to deploy into."
  type        = string
}

variable "machine_type" {
  description = "Node machine/instance type."
  type        = string
  default     = "e2-standard-2"
}

variable "gcp_project" {
  description = "GCP project id (required when cloud=gcp)."
  type        = string
  default     = ""
}

# --- AWS-only (required when cloud=aws) ---
variable "eks_role_arn" {
  type    = string
  default = ""
}

variable "node_role_arn" {
  type    = string
  default = ""
}

variable "subnet_ids" {
  type    = list(string)
  default = []
}
