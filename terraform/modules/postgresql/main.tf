# PostgreSQL — Bitnami Helm chart
# Provides the metadata database for Grafana (dashboards, users, data sources)

resource "helm_release" "postgresql" {
  name       = "postgresql"
  repository = "https://charts.bitnami.com/bitnami"
  chart      = "postgresql"
  version    = "16.4.1"
  namespace  = var.namespace

  set {
    name  = "auth.postgresPassword"
    value = var.password
  }

  set {
    name  = "auth.database"
    value = "grafana"
  }

  set {
    name  = "primary.persistence.size"
    value = "5Gi"
  }

  set {
    name  = "metrics.enabled"
    value = "true"
  }

  set {
    name  = "metrics.serviceMonitor.enabled"
    value = "false"
  }

  # Pod annotations for Alloy to discover and scrape metrics
  set {
    name  = "primary.podAnnotations.prometheus\\.io/scrape"
    value = "true"
  }

  set {
    name  = "primary.podAnnotations.prometheus\\.io/port"
    value = "9187"
  }

  timeout = 600

  wait = true
}
