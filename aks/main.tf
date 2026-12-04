resource "azurerm_resource_group" "aks" {
  name     = "terraform-rg-aks"
  location = var.location
}
