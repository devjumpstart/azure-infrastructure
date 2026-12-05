# Key Vault
resource "azurerm_key_vault" "aks_key_vault" {
  name                = var.key_vault_name
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"
  tags                = var.tags

  # Make it easy to destroy and recreate
  soft_delete_retention_days = 7
  purge_protection_enabled   = false

  # Allow Terraform to manage secrets
  rbac_authorization_enabled = true
  depends_on                 = [azurerm_kubernetes_cluster.main]
}

# Create the secrets
resource "azurerm_key_vault_secret" "db_host" {
  name         = "db-host"
  value        = azurerm_postgresql_flexible_server.n8n_db.fqdn
  key_vault_id = azurerm_key_vault.aks_key_vault.id
  tags         = var.tags

  depends_on = [azurerm_role_assignment.kv_admin]
}

resource "azurerm_key_vault_secret" "db_name" {
  name         = "db-name"
  value        = azurerm_postgresql_flexible_server_database.n8n.name
  key_vault_id = azurerm_key_vault.aks_key_vault.id
  tags         = var.tags
  depends_on   = [azurerm_role_assignment.kv_admin]
}

resource "azurerm_key_vault_secret" "db_user" {
  name         = "db-user"
  value        = azurerm_postgresql_flexible_server.n8n_db.administrator_login
  key_vault_id = azurerm_key_vault.aks_key_vault.id
  tags         = var.tags

  depends_on = [azurerm_role_assignment.kv_admin]
}

resource "azurerm_key_vault_secret" "db_password" {
  name         = "db-password"
  value        = var.postgres_admin_password
  key_vault_id = azurerm_key_vault.aks_key_vault.id
  tags         = var.tags

  depends_on = [azurerm_role_assignment.kv_admin]
}

resource "azurerm_key_vault_secret" "n8n_encryption_key" {
  name         = "n8n-encryption-key"
  value        = var.n8n_encryption_key
  key_vault_id = azurerm_key_vault.aks_key_vault.id
  tags         = var.tags
  # Keep the encryption key stable across redeployments.
  # Changing it would prevent n8n from decrypting credentials encrypted with the previous key.
  depends_on = [azurerm_role_assignment.kv_admin]
}
