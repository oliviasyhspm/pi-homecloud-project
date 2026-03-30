module "nextcloud_tailscale" {
  source             = "./modules/nextcloud-tailscale"
  tailscale_api_key  = "your-tailscale-api-key"
  server_name        = "nextcloud-server"
  tailscale_dns_name = "nextcloud.tailnet-name.ts.net"
  ssh_user           = "ubuntu"
  ssh_private_key    = "~/.ssh/id_rsa"
  server_ip          = "XXX.XXX.X.XXX" # Replace with your server's IP address
}
