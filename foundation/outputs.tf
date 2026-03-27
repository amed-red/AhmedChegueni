output "loadbalancer_ip" {
  description = "Public IP address of the Load Balancer"
  value       = scaleway_lb.loadbalancer.ip_address
}

output "cluster_name" {
  description = "Name of the Kubernetes cluster"
  value       = scaleway_k8s_cluster.cluster.name
}

output "cluster_id" {
  description = "ID of the Kubernetes cluster"
  value       = scaleway_k8s_cluster.cluster.id
}

output "database_id" {
  description = "Database ID"
  value       = scaleway_rdb_instance.database.id
}

output "database_node_type" {
  description = "Database node type"
  value       = scaleway_rdb_instance.database.node_type
}

output "registry_endpoint" {
  description = "Container registry endpoint"
  value       = scaleway_registry_namespace.registry.endpoint
}

output "bucket_name" {
  description = "Object storage bucket name"
  value       = scaleway_object_bucket.bucket.name
}