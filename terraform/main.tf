resource "proxmox_vm_qemu" "homelab_nodes" {
  for_each = var.vm_nodes

  name        = each.key
  target_node = var.target_node
  vmid        = each.value.vmid
  clone       = var.template_name
  full_clone  = true
  agent       = 1

  cores   = each.value.cores
  memory  = each.value.memory
  scsihw  = "virtio-scsi-single"
  os_type = "cloud-init"

  disks {
    scsi {
      scsi0 {
        disk {
          size    = each.value.disk_gb
          storage = var.storage
        }
      }
    }
  }

  network {
    model  = "virtio"
    bridge = "vmbr0"
  }

  ipconfig0 = "ip=${each.value.ip},gw=${var.gateway}"
  sshkeys   = var.ssh_public_key
}
