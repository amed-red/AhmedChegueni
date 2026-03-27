resource "scaleway_registry_namespace" "registry" {
  name        = "${var.environment}-container-registry"
  description = "Container registry for ${var.environment} environment"
  is_public   = false
}

resource "scaleway_k8s_cluster" "cluster" {
  name                        = "${var.environment}-k8s-cluster"
  version                     = "1.30.0"
  cni                         = "cilium"
  type                        = "kapsule"
  delete_additional_resources = false
  region                      = "fr-par"
}

resource "scaleway_k8s_pool" "nodes" {
  cluster_id = scaleway_k8s_cluster.cluster.id
  name       = "${var.environment}-nodes"
  node_type  = "DEV1-M"
  size       = 3
  region     = "fr-par"
}

resource "scaleway_rdb_instance" "database" {
  name          = "${var.environment}-database"
  node_type     = "db-dev-s"
  engine        = "PostgreSQL-15"
  is_ha_cluster = false
  region        = "fr-par"
}

resource "scaleway_object_bucket" "bucket" {
  name   = "${var.environment}-bucket"
  region = "fr-par"
}

resource "scaleway_lb" "loadbalancer" {
  name = "${var.environment}-loadbalancer"
  type = "LB-S"
}

resource "scaleway_domain_record" "dns" {
  dns_zone = "kiowy.net"
  name     = "validation"
  type     = "A"
  ttl      = 3600
  data     = scaleway_lb.loadbalancer.ip_address
}