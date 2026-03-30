variable "tailscale_api_key" {
  description = "API key for Tailscale provider"
  type        = string
}

variable "server_name" {
  description = "Name of the Nextcloud server in Tailscale"
  type        = string
}

variable "tailscale_dns_name" {
  description = "Tailscale DNS name for trusted domain"
  type        = string
}

variable "ssh_user" {
  description = "SSH user for remote exec"
  type        = string
}

variable "ssh_private_key" {
  description = "Path to SSH private key"
  type        = string
}

variable "server_ip" {
  description = "IP address of the Nextcloud server"
  type        = string
}
