# Pi HomeCloud Project

A self-hosted cloud solution running on a Raspberry Pi, powered by **Nextcloud** and secured with **Tailscale VPN**.  
This project demonstrates how to build a private, secure, and automated home cloud infrastructure using Terraform and shell scripts.

## 📂 Project Structure

- `main.tf`  
  Terraform configuration for provisioning and managing infrastructure.

- `nextcloud-tailscale/`  
  Contains Nextcloud setup integrated with Tailscale for secure access.

- `nextcloud-tailscale-shellscript/`  
  Shell scripts to automate installation, configuration, and deployment steps.

- `HomeCloud-Setup-Guide.md`  
  Documentation and step-by-step guide for setting up the project.

## 🚀 Features

- Secure file hosting with **Nextcloud**
- Private networking via **Tailscale VPN**
- Automated infrastructure deployment using **Terraform**
- Modular shell scripts for reproducibility
- Custom `.gitignore` to protect secrets and Terraform state files

## 🛠️ Requirements

- Raspberry Pi (or compatible Linux host)
- Installed tools:
  - Git
  - Terraform
  - Bash
  - Tailscale
- A GitHub account and repository access

## ⚙️ Setup Instructions

1. Clone the repository:
   ```bash
   git clone https://github.com/oliviasyhspm/pi-homecloud-project.git
   cd pi-homecloud-project

## Security Notes
Sensitive files (*.pem, *.key, *.tfvars) are excluded via .gitignore.
Use Tailscale ACLs to restrict access to your cloud.
