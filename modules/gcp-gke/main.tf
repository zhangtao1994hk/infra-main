
resource "google_container_cluster" "primary" {
  name     = "${var.name}-${var.env}"
  location = var.region

  remove_default_node_pool = true
  initial_node_count       = 1

  deletion_protection = false
  network             = var.network
  subnetwork          = var.subnetwork

  ip_allocation_policy {}

  # 私有集群：节点不带公网 IP，通过 Cloud NAT 出网
  private_cluster_config {
    enable_private_nodes    = true
    enable_private_endpoint = var.enable_private_endpoint
    master_ipv4_cidr_block  = var.master_ipv4_cidr_block
  }

  # 即使私有集群，master 授权网络仍然生效
  master_authorized_networks_config {
    cidr_blocks {
      cidr_block   = var.master_authorized_cidr
      display_name = "allowed"
    }
  }

  release_channel {
    channel = "REGULAR"
  }

  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }
}

resource "google_container_node_pool" "primary_nodes" {
  name     = "${var.name}-${var.env}-pool"
  cluster  = google_container_cluster.primary.name
  location = var.region

  autoscaling {
    min_node_count = var.min_nodes
    max_node_count = var.max_nodes
  }

  node_config {
    machine_type = var.machine_type
    disk_size_gb = var.disk_size_gb
    spot         = var.use_spot

    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }
}
