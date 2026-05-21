resource "google_compute_network" "vpc" {
  name                    = "${var.name}-${var.env}"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnets" {
  for_each = {
    for s in var.subnets : s.name => s
  }

  name          = each.value.name
  ip_cidr_range = each.value.cidr
  region        = each.value.region
  network       = google_compute_network.vpc.id
}

resource "google_compute_firewall" "internal" {
  name    = "${var.name}-${var.env}-internal"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
  }

  allow {
    protocol = "udp"
  }

  allow {
    protocol = "icmp"
  }

  source_ranges = ["10.0.0.0/8"]
}

resource "google_compute_firewall" "ssh" {
  name    = "${var.name}-${var.env}-ssh"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = var.ssh_source_ranges
}

resource "google_compute_firewall" "allow_web" {
  name    = "${var.name}-${var.env}-allow-web-ingress"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443", "8080"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["gke-node"]
}

resource "google_compute_router" "nat_router" {
  count   = var.cloud_nat_region != null ? 1 : 0
  name    = "${var.name}-${var.env}-nat-router"
  network = google_compute_network.vpc.name
  region  = var.cloud_nat_region
}

resource "google_compute_router_nat" "nat" {
  count                              = var.cloud_nat_region != null ? 1 : 0
  name                               = "${var.name}-${var.env}-nat"
  router                             = google_compute_router.nat_router[0].name
  region                             = var.cloud_nat_region
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"

  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}