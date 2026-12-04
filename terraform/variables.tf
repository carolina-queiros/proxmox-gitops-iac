variable "pm_api_url" {
  type = string
}

variable "pm_api_token_id" {
  type = string
}

variable "pm_api_token_secret" {
  type      = string
  sensitive = true
}

variable "pm_tls_insecure" {
  description = "Proxmox uses a self-signed cert by default, so this is true in my lab"
  type        = bool
  default     = true
}

variable "ssh_public_key" {
  type = string
}

variable "target_node" {
  type    = string
  default = "pve-01"
}

variable "template_name" {
  type    = string
  default = "debian-12-cloudinit-template"
}

variable "storage" {
  type    = string
  default = "local-lvm"
}

variable "gateway" {
  type    = string
  default = "10.10.20.1"
}

variable "vm_nodes" {
  type = map(object({
    vmid    = number
    cores   = number
    memory  = number
    disk_gb = number
    ip      = string
  }))
  default = {
    "lab-docker-01"  = { vmid = 210, cores = 4, memory = 8192, disk_gb = 32, ip = "10.10.20.21/24" }
    "lab-metrics-01" = { vmid = 211, cores = 2, memory = 4096, disk_gb = 32, ip = "10.10.20.22/24" }
  }
}
