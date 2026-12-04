output "vm_ips" {
  value = { for name, vm in var.vm_nodes : name => split("/", vm.ip)[0] }
}
