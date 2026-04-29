variable "namespace" {
  description = "Kubernetes namespace"
  type        = string
}

variable "admin_password" {
  description = "Grafana admin password"
  type        = string
  sensitive   = true
}

variable "postgresql_host" {
  description = "PostgreSQL hostname"
  type        = string
}

variable "postgresql_port" {
  description = "PostgreSQL port"
  type        = number
  default     = 5432
}

variable "postgresql_database" {
  description = "PostgreSQL database name"
  type        = string
  default     = "grafana"
}

variable "postgresql_user" {
  description = "PostgreSQL username"
  type        = string
  default     = "postgres"
}

variable "postgresql_password" {
  description = "PostgreSQL password"
  type        = string
  sensitive   = true
}
