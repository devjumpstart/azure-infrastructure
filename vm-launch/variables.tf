variable "subscription_id" {
  type        = string
  description = "The subscription ID for the Azure account."
}

variable "ssh_public_key" {
  description = "SSH public key for virtual machine authentication"
  type        = string
}