provider "tailscale" {
  api_key = var.tailscale_api_key
}

# Register the Nextcloud server in Tailscale
resource "tailscale_device" "nextcloud_server" {
  name = var.server_name
  tags = ["nextcloud", "homecloud"]
}

# Configure Nextcloud after deployment
resource "null_resource" "nextcloud_config" {
  provisioner "remote-exec" {
    inline = [
      # Trusted proxy
      "sudo snap run nextcloud.occ config:system:set trusted_proxies 0 --value=127.0.0.1",
      # Force HTTPS
      "sudo snap run nextcloud.occ config:system:set overwriteprotocol --value=https",
      # Trusted domain via Tailscale DNS
      "sudo snap run nextcloud.occ config:system:set trusted_domains 1 --value=${var.tailscale_dns_name}"
    ]
  }

  connection {
    type        = "ssh"
    user        = var.ssh_user
    private_key = file(var.ssh_private_key)
    host        = var.server_ip
  }
}
