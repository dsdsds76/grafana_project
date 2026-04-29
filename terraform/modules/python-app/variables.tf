variable "namespace" {
  description = "Kubernetes namespace"
  type        = string
}

variable "image" {
  description = "Docker image for the Python log generator"
  type        = string
  default     = "python-log-generator:latest"
}
