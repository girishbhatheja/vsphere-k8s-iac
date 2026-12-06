output "node_ips" {
  description = "Static IP of every node"
  value       = { for k, v in var.nodes : k => v.ip }
}

output "vm_moids" {
  description = "vSphere managed object IDs, handy for govc / troubleshooting"
  value       = { for k, vm in vsphere_virtual_machine.node : k => vm.moid }
}

output "ansible_inventory_path" {
  value = local_file.ansible_inventory.filename
}
