variable "local_dev_public_ip" {
  type        = string
  description = "Current public IPv4 address for local Kubernetes testing."
}

variable "hotspot_public_ip" {
  type        = string
  description = "Current public IPv4 address for temporary phone hotspot testing."
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "local_kubernetes" {
  name             = "local-kubernetes"
  server_id        = azurerm_postgresql_flexible_server.photogallery.id
  start_ip_address = var.local_dev_public_ip
  end_ip_address   = var.local_dev_public_ip
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "phone_hotspot_temporary" {
  name             = "phone-hotspot-temporary"
  server_id        = azurerm_postgresql_flexible_server.photogallery.id
  start_ip_address = var.hotspot_public_ip
  end_ip_address   = var.hotspot_public_ip
}

