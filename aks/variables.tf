variable "location" {
  type        = string
  default     = "westus2"
  description = "Azure region for resources"
}

variable "subscription_id" {
  type        = string
  description = "Azure subscription ID"
}

variable "size" {
  type        = string
  default     = "Standard_D2s_v7"
  description = "Size of the virtual machine"
}

variable "postgres_admin_password" {
  type        = string
  sensitive   = true
  description = "Password for the PostgreSQL admin user"
}

variable "postgres_admin_username" {
  type        = string
  description = "Username for the PostgreSQL admin user"
}

variable "n8n_encryption_key" {
  type        = string
  sensitive   = true
  description = "Encryption key for n8n"
}

variable "resource_group_name" {
  type    = string
  default = "terraform-rg-aks"
}

variable "cluster_name" {
  type    = string
  default = "terraform-aks-cluster"
}

variable "dns_prefix" {
  type    = string
  default = "terraform-aks"
}

variable "postgres_server_name" {
  type        = string
  description = "Globally unique PostgreSQL server name"
}

variable "key_vault_name" {
  type        = string
  description = "Globally unique Azure Key Vault name"
}

variable "tags" {
  description = "Common tags applied to Azure resources"
  type        = map(string)

  default = {
    Project     = "n8n"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }

}
variable "kubernetes_version" {
  description = "AKS Kubernetes version"
  type        = string
  default     = "1.36.5"
}