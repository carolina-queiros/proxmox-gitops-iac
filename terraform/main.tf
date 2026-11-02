resource "proxmox_vm_qemu" "homelab_nodes" {
  for_each    = var.vm_nodes
  name        = each.key
  target_node = "pve-01"
  vmid        = each.value.vmid
  clone       = "debian-12-cloudinit-template"
  full_clone  = true
  agent       = 1
  cores       = each.value.cores
  memory      = each.value.memory
  scsihw      = "virtio-scsi-single"
  disk {
    slot    = "scsi0"
    size    = "32G"
    type    = "disk"
    storage = "local-lvm"
  }
  network {
    model  = "virtio"
    bridge = "vmbr0"
  }
  os_type   = "cloud-init"
  ipconfig0 = "ip=${each.value.ip},gw=10.10.20.1"
  sshkeys   = var.ssh_public_key
}
