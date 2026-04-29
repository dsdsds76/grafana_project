variable "kubeconfig_path" {
  description = "Path to the kubeconfig file"
  type        = string
  default     = "~/.kube/config"
}

variable "namespace" {
  description = "Kubernetes namespace for the observability stack"
  type        = string
  default     = "observability"
}

variable "grafana_admin_password" {
  description = "Admin password for Grafana"
  type        = string
  default     = "admin"
  sensitive   = true
}

variable "postgresql_password" {
  description = "Password for the PostgreSQL database"
  type        = string
  default     = "grafana-pg-pass"
  sensitive   = true
}

variable "python_app_image" {
  description = "Docker image for the Python log generator app"
  type        = string
  default     = "python-log-generator:latest"
}
