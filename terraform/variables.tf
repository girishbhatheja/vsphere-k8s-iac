# --- vCenter connection -----------------------------------------------------
variable "vsphere_server" {
  description = "vCenter FQDN or IP"
  type        = string
}

variable "vsphere_user" {
  description = "vCenter user with VM provisioning rights"
  type        = string
}

variable "vsphere_password" {
  description = "vCenter password (pass via TF_VAR_vsphere_password, never commit it)"
  type        = string
  sensitive   = true
}

variable "vsphere_allow_unverified_ssl" {
  description = "Allow self-signed vCenter certificates (homelab only)"
  type        = bool
  default     = true
}

# --- vSphere inventory ------------------------------------------------------
variable "vsphere_datacenter" {
  type = string
}

variable "vsphere_cluster" {
  type = string
}

variable "vsphere_datastore" {
  type = string
}

variable "vsphere_network" {
  description = "Port group the VMs connect to"
  type        = string
}

variable "vm_template" {
  description = "Ubuntu 24.04 template with open-vm-tools and cloud-init"
  type        = string
}

variable "vm_folder" {
  description = "VM folder created for the cluster"
  type        = string
  default     = "k8s-homelab"
}

# --- Guest network ----------------------------------------------------------
variable "domain" {
  type    = string
  default = "lab.local"
}

variable "ipv4_netmask" {
  description = "Prefix length, e.g. 24"
  type        = number
  default     = 24
}

variable "ipv4_gateway" {
  type = string
}

variable "dns_servers" {
  type    = list(string)
  default = ["1.1.1.1", "8.8.8.8"]
}

variable "ssh_user" {
  description = "User baked into the template, used by Ansible"
  type        = string
  default     = "ubuntu"
}

# --- Cluster nodes ----------------------------------------------------------
variable "nodes" {
  description = "Map of VM name => sizing, static IP and Kubernetes role"
  type = map(object({
    role      = string
    ip        = string
    cpus      = number
    memory_mb = number
    disk_gb   = number
  }))

  validation {
    condition     = alltrue([for n in values(var.nodes) : contains(["control-plane", "worker"], n.role)])
    error_message = "Each node role must be either \"control-plane\" or \"worker\"."
  }

  validation {
    condition     = length([for n in values(var.nodes) : n if n.role == "control-plane"]) >= 1
    error_message = "At least one control-plane node is required."
  }
}
