# Declarative Homelab Infrastructure as Code (Proxmox + OpenTofu + Ansible)

Infrastructure-as-Code repository used to provision and configure Debian 12 virtual machines on my Proxmox VE host. Built to avoid manual VM setup and configuration drift when rebuilding lab nodes.

## Workflow

1. **VM Provisioning (`terraform/`):** Uses OpenTofu/Terraform (`Telmate/proxmox` provider) to clone a Debian 12 Cloud-Init template, allocate CPU/RAM/VirtIO disks on `local-lvm`, and inject static IP + SSH key settings.
2. **OS Hardening & Runtime Setup (`ansible/`):** Runs idempotent playbooks to install Docker, `qemu-guest-agent`, and `fail2ban`, applies a hardened `/etc/ssh/sshd_config` via Jinja2 (`ansible/templates/sshd_config.j2`), and enables `ufw` default-deny firewall rules.
3. **CI Validation (`.github/workflows/iac-validate.yml`):** Automated pipeline checking HCL formatting (`tofu fmt -check`) and Ansible playbook syntax on every push.

## Usage

1. Provision VMs on Proxmox:
   `cd terraform && cp terraform.tfvars.example terraform.tfvars && tofu init && tofu apply`
2. Apply OS baseline and Docker configuration:
   `cd ../ansible && ansible-playbook -i inventory/hosts.ini site.yml`
