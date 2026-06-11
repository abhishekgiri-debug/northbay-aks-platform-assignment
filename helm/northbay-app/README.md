# NorthBay AKS Helm Chart

## Overview

This Helm chart deploys the NorthBay application to Azure Kubernetes Service (AKS) using enterprise deployment patterns.

### Features

* AKS deployment
* Private Azure Container Registry (ACR)
* Azure Key Vault integration
* Azure Workload Identity
* Secrets Store CSI Driver
* Blue-Green deployment strategy
* Horizontal Pod Autoscaler
* NGINX Ingress support
* Production-ready configuration

---

## Architecture

Application images are stored in Azure Container Registry (ACR).

AKS is configured with ACR integration, allowing workloads to pull images without storing credentials in Kubernetes.

Application secrets are stored in Azure Key Vault and exposed to pods through the Secrets Store CSI Driver using Azure Workload Identity.

Traffic routing is managed through a Kubernetes Service object that can dynamically switch between Blue and Green deployments.

---

## Deployment

Install chart:

```bash
helm install northbay-app ./northbay-app
```

Upgrade deployment:

```bash
helm upgrade northbay-app ./northbay-app
```

---

## Blue-Green Deployment

Deploy new version to Green environment.

Validate application health.

Switch traffic:

```yaml
deployment:
  activeColor: green
```

Execute:

```bash
helm upgrade northbay-app ./northbay-app
```

Traffic immediately shifts to Green.

Rollback is performed by changing activeColor back to blue.

---

## Security

* Azure Workload Identity
* Azure Key Vault
* No secrets stored in Git
* Private ACR
* RBAC-enabled AKS

---

## Scalability

Horizontal Pod Autoscaler automatically scales workloads based on CPU utilization.

Minimum Replicas: 3

Maximum Replicas: 10
