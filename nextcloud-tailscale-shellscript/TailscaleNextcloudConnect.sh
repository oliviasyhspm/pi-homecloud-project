#!/bin/bash
set -e

# 1. Install Tailscale
curl -fsSL https://tailscale.com/install.sh | sh

# 2. Bring Tailscale up (you’ll authenticate via GitHub in browser)
sudo tailscale up --authkey=${TAILSCALE_AUTH_KEY}

# 3. Configure Nextcloud trusted proxies
sudo snap run nextcloud.occ config:system:set trusted_proxies 0 --value=127.0.0.1

# 4. Force HTTPS
sudo snap run nextcloud.occ config:system:set overwriteprotocol --value=https

# 5. Add Tailscale DNS name as trusted domain
sudo snap run nextcloud.occ config:system:set trusted_domains 1 --value="${TAILSCALE_DNS_NAME}"

echo "Tailscale and Nextcloud are configured. You can access Nextcloud at https://${TAILSCALE_DNS_NAME}"