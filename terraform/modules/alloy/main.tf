# Grafana Alloy — Unified telemetry collector
# Deployed as DaemonSet to collect metrics, logs, and traces from all pods

resource "helm_release" "alloy" {
  name       = "alloy"
  repository = "https://grafana.github.io/helm-charts"
  chart      = "alloy"
  version    = "0.12.0"
  namespace  = var.namespace

  values = [
    templatefile("${path.module}/values.yaml", {
      namespace = var.namespace
    })
  ]

  timeout = 600
  wait    = true
}
