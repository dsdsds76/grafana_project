output "grafana_admin_password" {
  description = "Grafana admin password"
  value       = var.grafana_admin_password
  sensitive   = true
}

output "grafana_service" {
  description = "Grafana service name for port-forwarding"
  value       = "grafana.${var.namespace}.svc.cluster.local"
}

output "namespace" {
  description = "Namespace where the stack is deployed"
  value       = var.namespace
}

output "port_forward_command" {
  description = "Command to port-forward Grafana"
  value       = "kubectl port-forward -n ${var.namespace} svc/grafana 3000:80"
}
