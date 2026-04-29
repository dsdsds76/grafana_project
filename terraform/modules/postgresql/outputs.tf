output "host" {
  description = "PostgreSQL service hostname"
  value       = "postgresql.${var.namespace}.svc.cluster.local"
}

output "port" {
  description = "PostgreSQL port"
  value       = 5432
}

output "database" {
  description = "Database name"
  value       = "grafana"
}

output "username" {
  description = "PostgreSQL username"
  value       = "postgres"
}

output "connection_string" {
  description = "Full PostgreSQL connection string for Grafana"
  value       = "postgres://postgres:${var.password}@postgresql.${var.namespace}.svc.cluster.local:5432/grafana?sslmode=disable"
  sensitive   = true
}
