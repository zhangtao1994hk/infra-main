variable "region" {}
variable "project_id" {}

variable "network" {}
variable "subnetwork" {}

variable "min_nodes" {
  default = 1
}

variable "max_nodes" {
  default = 3
}

variable "machine_type" {
  default = "e2-medium"
}

variable "name" {
  type = string
}

variable "env" {
  type = string
}
variable "disk_size_gb" {
  description = "Boot disk size in GB for each node"
  type        = number
  default     = 50
}

variable "use_spot" {
  description = "Whether to use spot instances"
  type        = bool
  default     = false
}

variable "enable_private_endpoint" {
  description = "If true, control plane is only accessible via private IP (no public endpoint)"
  type        = bool
  default     = false
}

variable "master_ipv4_cidr_block" {
  description = "CIDR block for the GKE master control plane (must be /28)"
  type        = string
  default     = "172.16.0.0/28"
}

variable "master_authorized_cidr" {
  description = "CIDR block authorized to access the GKE master endpoint"
  type        = string
  default     = "0.0.0.0/0"
}
