variable "pm_api_url" { type = string }
variable "pm_api_token_id" { type = string }
variable "pm_api_token_secret" { type = string }
variable "ssh_public_key" { type = string }
variable "vm_nodes" {
  type = map(object({ vmid = number, cores = number, memory = number, ip = string }))
  default = {
    "lab-docker-01"  = { vmid = 210, cores = 4, memory = 8192, ip = "10.10.20.21/24" }
    "lab-metrics-01" = { vmid = 211, cores = 2, memory = 4096, ip = "10.10.20.22/24" }
  }
}
