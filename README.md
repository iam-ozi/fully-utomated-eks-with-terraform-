# fully-utomated-eks-with-terraform-
Fully Automated EKS Project with Terraform. Covers multiple automation tools: Terraform + Helm + GitOps + Jenkins + ArgoCD

This project provisions a complete Kubernetes platform on AWS EKS using full automation, inspired by the “Fully Automated EKS Project” YouTube workflow. It follows Infrastructure-as-Code (IaC), GitOps, and DevOps best practices to build a scalable, production-ready Kubernetes environment with no manual steps.

🏗️ Project Overview

This repository achieves:

Automated AWS infrastructure provisioning
using Terraform modules (VPC, subnets, IAM, EKS, node groups).

Automated Kubernetes add-ons installation
via Helm (Ingress, Metrics Server, Cluster Autoscaler, etc.).

Fully automated CI/CD pipeline
using Jenkins or GitHub Actions for:

Terraform plan/apply

Docker build & push

Deployment to EKS

GitOps-driven deployment
via ArgoCD for declarative Kubernetes app lifecycle management.

No manual clicks in the AWS Console.
Everything — from VPC creation to application deployment — is automated.

🔧 Tech Stack
Layer	Tools
Infrastructure	Terraform, AWS Provider
Orchestration	Amazon EKS (managed Kubernetes)
Networking	AWS VPC, NAT, IGW, Route Tables
Automation	Jenkins or GitHub Actions
GitOps	ArgoCD
Packaging	Helm Charts
Container Registry	DockerHub / ECR
Monitoring (optional)	Prometheus & Grafana

Repository Structure
.
├── infrastructure
│   ├── vpc/
│   ├── iam/
│   ├── eks/
│   ├── node-groups/
│   ├── helm-addons/
│   └── backend.tf
│
├── gitops/
│   ├── argo-apps/
│   └── helm-charts/
│
├── jenkins/
│   └── Jenkinsfile
│
├── applications/
│   └── sample-app/
│       ├── Dockerfile
│       ├── deployment.yaml
│       └── service.yaml
│
└── README.md

Prerequisites

Ensure the following are installed:

AWS CLI

Terraform ≥ v1.5

Kubectl

Helm ≥ v3

Docker

Jenkins (local or EC2) or GitHub Actions

ArgoCD (installed via Helm)