variable "pm_api_url" {
  description = "Proxmox API URL (например https://192.168.1.100:8006)"
  type        = string
}

variable "pm_api_token_id" {
  description = "Proxmox API token ID (user@realm!token)"
  type        = string
  sensitive   = true
}

variable "pm_api_token_secret" {
  description = "Proxmox API token secret UUID"
  type        = string
  sensitive   = true
}

variable "vm_name" {
  type    = string
  default = "terraform-vm"
}

variable "vm_node" {
  type    = string
  default = "proxmox"
}

variable "vm_cores" {
  type    = number
  default = 2
}

variable "vm_memory" {
  type    = number
  default = 2048
}

variable "vm_user" {
  type    = string
  default = "alma"
}

variable "vm_password" {
  type      = string
  sensitive = true
}

variable "vm_ssh_key" {
  type    = string
  default = ""
}

variable "vm_storage" {
  description = "Имя хранилища Proxmox"
  type        = string
  default     = "local"
}