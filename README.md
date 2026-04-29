# Grafana Observability Stack

A fully automated observability stack deployed on Kubernetes using **Helm charts** managed by **Terraform**.

## Architecture

```
┌─────────────────────────┐
│  Container 1             │
│  Python FastAPI App      │
│  (Logs + Traces + 5%    │
│   Error Rate)            │
│  ─── OTLP ──────────┐   │
└─────────────────────┐│   │
                      ││   │
┌─────────────────────▼▼───┐
│  Grafana Alloy            │
│  (DaemonSet Collector)    │
│  ─ OTLP Receiver          │
│  ─ Pod Metric Scraping    │
│  ─ Container Log Tailing  │
└────┬────────┬────────┬───┘
     │        │        │
     ▼        ▼        ▼
┌────────┐┌────────┐┌──────┐
│  Loki  ││ Mimir  ││Tempo │   Container 2
│ (Logs) ││(Metrics││(Trace│   Grafana Stack
└────┬───┘└────┬───┘└──┬───┘
     │         │       │
     ▼         ▼       ▼
┌──────────────────────────┐
│       Grafana             │
│  (Dashboard + Explore)    │
│  ─ Loki data source       │
│  ─ Mimir data source      │
│  ─ Tempo data source      │
│  ─ Trace↔Log correlation  │
└──────────┬───────────────┘
           │
           ▼
┌──────────────────────────┐
│  Container 3              │
│  PostgreSQL               │
│  (Grafana metadata DB)    │
└──────────────────────────┘
```

## Components

| Component | Helm Chart | Purpose |
|-----------|-----------|---------|
| **Python App** | K8s Deployment | Generates logs, traces, and metrics with 5% error rate |
| **PostgreSQL** | bitnami/postgresql | Stores Grafana metadata (dashboards, users, data sources) |
| **Loki** | grafana/loki | Log aggregation (monolithic, filesystem storage) |
| **Mimir** | grafana/mimir-distributed | Metrics storage (monolithic, filesystem storage) |
| **Tempo** | grafana/tempo | Distributed tracing (monolithic, local storage) |
| **Grafana** | grafana/grafana | Visualization with pre-provisioned data sources |
| **Alloy** | grafana/alloy | Unified telemetry collector (DaemonSet) |

## Prerequisites

- Kubernetes cluster with `kubectl` configured
- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.5.0
- [Docker](https://docs.docker.com/get-docker/) (to build the Python app image)
- [Helm](https://helm.sh/docs/intro/install/) >= 3.0 (used by Terraform's Helm provider)

## Quick Start

### 1. Build the Python App Image

```bash
cd python-app
docker build -t python-log-generator:latest .
```

> **Note**: If using Kind, load the image into the cluster:
> ```bash
> kind load docker-image python-log-generator:latest --name <cluster-name>
> ```

### 2. Deploy with Terraform

```bash
cd terraform

# Initialise providers and modules
terraform init

# Preview the deployment plan
terraform plan

# Deploy everything
terraform apply
```

### 3. Access Grafana

```bash
# Port-forward Grafana to localhost:3000
kubectl port-forward -n observability svc/grafana 3000:80

# Open in browser: http://localhost:3000
# Default credentials: admin / admin
```

## Exploring Your Data

### Logs (Loki)
1. Go to **Explore** → Select **Loki** data source
2. Query: `{app="python-log-generator"}`
3. Filter errors: `{app="python-log-generator"} |= "ERROR"`

### Metrics (Mimir)
1. Go to **Explore** → Select **Mimir** data source
2. Query: `app_requests_total`
3. Error rate: `rate(app_errors_total[5m]) / rate(app_requests_total[5m])`

### Traces (Tempo)
1. Go to **Explore** → Select **Tempo** data source
2. Search by service: `python-log-generator`
3. Click a trace to see the full span waterfall
4. Click **Logs for this span** to jump to correlated logs in Loki

## Configuration

| Variable | Default | Description |
|----------|---------|-------------|
| `namespace` | `observability` | Kubernetes namespace |
| `grafana_admin_password` | `admin` | Grafana admin password |
| `postgresql_password` | `grafana-pg-pass` | PostgreSQL password |
| `python_app_image` | `python-log-generator:latest` | Docker image for the Python app |
| `kubeconfig_path` | `~/.kube/config` | Path to kubeconfig |

Override via:
```bash
terraform apply -var="grafana_admin_password=mysecretpassword"
```

## Teardown

```bash
cd terraform
terraform destroy
```

## Project Structure

```
├── terraform/
│   ├── main.tf                 # Root module — orchestrates all components
│   ├── providers.tf            # Helm + Kubernetes provider config
│   ├── variables.tf            # Input variables
│   ├── outputs.tf              # Output values
│   ├── versions.tf             # Provider version constraints
│   └── modules/
│       ├── namespace/          # Kubernetes namespace
│       ├── postgresql/         # Bitnami PostgreSQL
│       ├── loki/               # Grafana Loki (logs)
│       ├── mimir/              # Grafana Mimir (metrics)
│       ├── tempo/              # Grafana Tempo (traces)
│       ├── grafana/            # Grafana dashboard
│       ├── alloy/              # Grafana Alloy (collector)
│       └── python-app/         # Python log generator
├── python-app/
│   ├── Dockerfile              # Multi-stage build
│   ├── requirements.txt        # Python dependencies
│   └── app/
│       └── main.py             # FastAPI application
└── README.md
```
