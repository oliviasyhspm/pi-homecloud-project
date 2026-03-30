output "tailscale_device_id" {
  value = tailscale_device.nextcloud_server.id
}

output "nextcloud_domain" {
  value = var.tailscale_dns_name
}
