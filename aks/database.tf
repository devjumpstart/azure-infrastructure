# DB

resource "azurerm_postgresql_flexible_server" "n8n_db" {

  name                = var.postgres_server_name
  resource_group_name = azurerm_resource_group.aks.name
  location            = azurerm_resource_group.aks.location
  # zone                = "2"
  tags = var.tags

  administrator_login    = var.postgres_admin_username
  administrator_password = var.postgres_admin_password

  sku_name   = "B_Standard_B1ms"
  storage_mb = 32768
  version    = "16"

  backup_retention_days = 7

  # Allow Azure services access (needed for AKS)
  public_network_access_enabled = true

  lifecycle {
    # Protect the database from accidental destruction by Terraform.
    prevent_destroy = true

    # Azure assigns the zone when one isn't specified. Ignore that computed value
    # so Terraform doesn't try to unset or reconcile it on later applies.
    ignore_changes = [
      zone
    ]
  }
}

resource "azurerm_postgresql_flexible_server_database" "n8n" {
  name      = "n8n"
  server_id = azurerm_postgresql_flexible_server.n8n_db.id
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "allow_azure_services" {
  name             = "AllowAzureServices"
  server_id        = azurerm_postgresql_flexible_server.n8n_db.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}
