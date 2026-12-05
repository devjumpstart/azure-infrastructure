# Azure Infrastructure with Terraform

Infrastructure as Code implementations for Microsoft Azure,
demonstrating cloud infrastructure engineering, Kubernetes,
networking, security and infrastructure automation.

## Infrastructure Projects

| Project | Description |
| --- | --- |
| [AKS](./aks) | Kubernetes infrastructure with Azure Key Vault, PostgreSQL, Cilium networking and managed identities |
| [Reusable Modules](./modules-practice) | Modular Terraform infrastructure provisioning |
| [Virtual Machine](./vm-launch) | Azure Linux VM provisioning, virtual networking and SSH authentication |

## Technology Stack

- Microsoft Azure
- Terraform
- Azure Kubernetes Service (AKS)
- Azure Key Vault
- Azure PostgreSQL Flexible Server
- Azure RBAC and Managed Identities
- Cilium and Azure CNI Overlay
- Kubernetes and Kustomize
- Traefik and cert-manager
- GitHub Actions

## Engineering Practices

- Declarative infrastructure provisioning
- Parameterized resource configuration
- Consistent resource tagging
- Provider version management and dependency locking
- Centralized secrets management
- Automated infrastructure validation
- Protected branches and pull request workflows

## Continuous Integration

GitHub Actions independently validates each Terraform
configuration through:

- Terraform formatting checks
- Provider and module initialization
- Terraform configuration validation

All three validation checks are required before merging
pull requests into the protected main branch.

## Local Validation

```bash
terraform fmt -check -recursive

for dir in aks modules-practice vm-launch; do
  terraform -chdir="$dir" init -backend=false -lockfile=readonly &&
  terraform -chdir="$dir" validate || exit 1
done
```

## Security and Deployment Considerations

- Credentials and Terraform state must remain outside Git.
- Application secrets are managed through Azure Key Vault.
- Provider dependencies are verified using committed lock files.
- Review network exposure and access controls before deployment.
- Development configurations require additional hardening
  before production use.

CI validation does not perform infrastructure deployments
or verify runtime application connectivity.

## Author

Ola Crown

[Portfolio](https://olakunle.ca) |
[GitHub](https://github.com/devjumpstart)
