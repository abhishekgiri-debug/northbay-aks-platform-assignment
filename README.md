# NorthBay AKS Platform Assignment

## Solution Overview

This repository contains the design and implementation artifacts for a secure, private Azure Kubernetes Service (AKS) platform built using Infrastructure as Code (Terraform), GitOps (ArgoCD), and CI/CD automation (Azure DevOps).

The solution follows Azure security best practices and demonstrates a production-oriented deployment model with private networking, workload identity, Azure Key Vault integration, and blue-green deployment capabilities.

---

## Architecture Components

### Infrastructure

* Private Azure Kubernetes Service (AKS)
* Private Azure Container Registry (ACR)
* Azure Key Vault
* Azure Virtual Network and Subnets
* Private Endpoints
* Private DNS Zones
* User Assigned Managed Identity / Workload Identity

### Deployment & Operations

* Azure DevOps YAML Pipelines
* Helm Charts
* ArgoCD GitOps Configuration
* Blue-Green Deployment Strategy

---

## Security Controls

* Private AKS API Server
* Private ACR Access
* Private Key Vault Access
* Azure Workload Identity
* Least Privilege RBAC
* Secret Retrieval through Key Vault CSI Driver
* Network Isolation through Private Endpoints
* No Public Exposure of Core Services

---

## Repository Structure

```text
aks-infra/
├── Azure_Terraform/

argocd/
├── Application Manifests

helm/
├── northbay-app/

pipelines/
├── Azure DevOps YAML Pipelines

docs/
├── Architecture Diagram
├── Solution Overview
├── Deployment Guide
├── CI/CD Design
```

---

## Deliverables

* Architecture Design
* Terraform Infrastructure Code
* Azure DevOps CI/CD Pipelines
* Helm Charts
* ArgoCD Configuration
* Deployment Documentation
* Security Design Documentation

---

## Assumptions

* Azure resources are deployed within a dedicated subscription.
* Private DNS zones are used for name resolution of private endpoints.
* Azure DevOps uses a self-hosted agent running within the private network.
* Workload Identity is used instead of Kubernetes secrets wherever possible.

---

## Author

Abhishek Giri
Azure Cloud Architect
NorthBay AKS Platform Assignment
