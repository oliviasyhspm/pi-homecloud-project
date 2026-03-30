# HomeCloud Setup Guide

A step-by-step guide to setting up a private home server using a Raspberry Pi, NVMe SSD, Nextcloud, and Tailscale.

## 🔗 Prerequisite Links
* **Raspberry Pi Imager:** [Download here](https://www.raspberrypi.com/software/)
* **rpi-clone Utility:** [Documentation](https://rpi-clone.jeffgeerling.com/)
* **Nextcloud:** [Official Website](https://nextcloud.com)
* **Tailscale:** [Download](https://tailscale.com/download)

---

## 🛠 Hardware & Boot Configuration

### 1. Initial Access
SSH into your Raspberry Pi (nicknamed `homecloud`) to run commands remotely:
ssh <username>@homecloud.

### 2. Storage Setup
Connect NVMe SSD via USB adapter.
Format and mount the drive.

### 3. Append the line kernel=kernel8.img to the Raspberry Pi’s boot configuration file. 

`echo "kernel=kernel8.img" | sudo tee -a /boot/firmware/config.txt`

This forces the Pi to boot using the 64-bit kernel (kernel8.img). It’s often required when using newer hardware like NVMe SSDs or when running a 64-bit OS. 

### 4. Rpi-clone from SD Card to NVMe SSD

https://rpi-clone.jeffgeerling.com/`

`curl https://raw.githubusercontent.com/geerlingguy/rpi-clone/master/install | sudo bash`

Download and run the installation script for rpi-clone, a tool that clones your Raspberry Pi’s SD card to another drive (NVMe). This sets up the utility to duplicate the system in the initial SD card onto the NVMe SSD.

### 5. NVMe bootable SSD 

`sudo rpi-clone nvme0n1`

Runs the cloning process, copying the contents of the current SD card boot drive onto the NVMe SSD (nvme0n1).
This prepares the NVMe SSD as a bootable replacement for the SD card. After cloning, the Pi is configured to boot directly from the SSD, which is faster and more reliable.

`sudo shutdown -h now`
Shut down Pi to reboot to OS using NVMe

### 6. Nextcloud Installation

`https://nextcloud.com/install/`

`sudo apt install snapd -y` 

`sudo snap install nextcloud`

`sudo snap services`

### 7. IP address of Pi
`ip a`
look for first wlan0 inet

### 8. Tailscale Installation

`https://tailscale.com/download`

`curl -fsSL https://tailscale.com/install.sh | sh`

Start tailscale service
`sudo tailscale up`
Authentication with chosen identity provider (GitHub) is prompted to connect machine to private VPN.

### 9. Configure NextCloud to work through Tailscale VPN

`sudo snap run nextcloud.occ config:system:set trusted_proxies 0 --value=127.0.0.1`
Configures Nextcloud to trust requests coming through the local proxy (127.0.0.1). Since traffic may be proxied, Nextcloud needs to know which IPs are safe. Prevents Nextcloud from rejecting proxied requests.

`sudo snap run nextcloud.occ config:system:set overwriteprotocol --value=https`
Forces Nextcloud to always use HTTPS in generated links. Ensures secure connections when accessed remotely over Tailscale. Users won’t be redirected to insecure HTTP URLs.

`sudo snap run nextcloud.occ config:system:set trusted_domains 1 --value="YOUR-TAILSCALE-DNS-NAME"`
Adds Tailscale DNS name (MagicDNS or assigned hostname) as a trusted domain. Nextcloud only allows access from explicitly trusted domains. Reach Nextcloud via your Tailscale DNS name without warnings or errors.








