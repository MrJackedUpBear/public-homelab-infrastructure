# Homelab Infrastructure

Sanitized IaC and configuration files for my homelab; covering Proxmox VMs and LXCs, a Kubespray-built Kubernetes cluster, ArgoCD apps, and standalone Docker Compose stacks.

Private IPs, internal domains, and secrets are removed or replaced with `.example` templates and Infisical references.

## Overview

- **Terraform:** Provisions Proxmox VMs and LXC containers from templates and ISO images.
- **Ansible:** Handles base OS setup, host config, and container runtime prep.
- **Kubespray:** Bootstraps the Kubernetes cluster inventory and `group_vars`.
- **Kubernetes & ArgoCD:** Deploys cluster workloads, ingress/load balancing, and storage via GitOps.
- **Docker Compose:** Runs legacy standalone services outside the cluster.
- **GitHub Actions:** Runs checks and automation workflows under `.github/workflows`.

## Layout

```text
.
├── terraform/           # Proxmox VM and LXC definitions
├── ansible/             # Host playbooks and inventory templates
├── kubespray/           # Cluster inventory and group_vars
├── kubernetes/          # ArgoCD manifests, Helm values, and app configs
├── docker-compose/      # Standalone Compose stacks
└── .github/workflows/   # CI/CD workflows
```
