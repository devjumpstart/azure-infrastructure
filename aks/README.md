# n8n on Azure Kubernetes Service

A production-style deployment of [n8n](https://n8n.io/) on Azure Kubernetes Service (AKS), built with Terraform and Kubernetes.

The goal of this project was not simply to get n8n running. I wanted to build the surrounding infrastructure properly: external PostgreSQL, centralized secret management, persistent storage, ingress, TLS, and a repeatable deployment workflow.

## Architecture

```mermaid
flowchart TD
    User[User] --> CF[Cloudflare DNS / Proxy]
    CF --> TR[Traefik Ingress Controller]
    TR --> ING[n8n Ingress]
    ING --> SVC[n8n ClusterIP Service]
    SVC --> POD[n8n Pod]

    POD --> PVC[PersistentVolumeClaim]
    POD --> PG[Azure PostgreSQL Flexible Server]

    POD --> CSI[Secrets Store CSI Driver]
    CSI --> KV[Azure Key Vault]

    CM[cert-manager] --> LE[Let's Encrypt]
    CM --> ING

    TF[Terraform] --> AKS[Azure Kubernetes Service]
    TF --> PG
    TF --> KV
    TF --> RBAC[Azure RBAC / Managed Identity]

    AKS --> POD

```

## Prerequisites

- Terraform and Azure CLI
- An Azure subscription with appropriate permissions
- kubectl
- Traefik Ingress Controller
- cert-manager
- A configured DNS domain

## Infrastructure Deployment

From the `aks/` directory:

```bash
az login
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

Supply the required Terraform variables through a local
`terraform.tfvars` file. Never commit credentials or
sensitive variable values.

## Kubernetes Deployment

Before deploying the manifests, update the following
configuration values for your Azure environment:

| Manifest | Required configuration |
| --- | --- |
| n8n-secret.yaml | Managed identity client ID, tenant ID and Key Vault name |
| n8n-configmap.yaml | PostgreSQL hostname and database name |
| n8n-ingress.yaml | Application domain |
| cert-manager/cluster-issuer.yaml | ACME email address |

Retrieve the available infrastructure values using:

```bash
terraform output
az account show --query tenantId -o tsv
```

With Traefik and cert-manager installed, and the correct
Kubernetes context selected, deploy the resources:

```bash
kubectl apply -f kubernetes-manifests/cert-manager/cluster-issuer.yaml
kubectl apply -k kubernetes-manifests
```

## Security Considerations

- Azure Key Vault provides centralized secrets management.
- Managed identity eliminates hardcoded Azure authentication credentials.
- Kubernetes containers run as non-root with restricted capabilities.
- PostgreSQL connections use TLS.
- Terraform lifecycle protection prevents accidental database destruction.

## Production Considerations

The current configuration is intended for development and
demonstration purposes. Production deployments should consider:

- Private PostgreSQL connectivity and restricted firewall rules.
- Dedicated database application credentials.
- Multiple Kubernetes worker nodes.
- Automated secret rotation.
- Secure remote Terraform state.
- Key Vault purge protection.
- Secure cookies for HTTPS access.
- Monitoring, alerting and disaster recovery.

## Validation

Terraform formatting and configuration validation are
automated through GitHub Actions. End-to-end deployment
and application connectivity require separate runtime validation.