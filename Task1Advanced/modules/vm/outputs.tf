output "vm_id" {
  description = "ID of the created VM instance"
  value       = yandex_compute_instance.this.id
}

output "vm_name" {
  description = "Name of the created VM instance"
  value       = yandex_compute_instance.this.name
}

output "vm_fqdn" {
  description = "FQDN of the created VM instance"
  value       = yandex_compute_instance.this.fqdn
}

output "internal_ip" {
  description = "Internal IP address of the VM"
  value       = yandex_compute_instance.this.network_interface[0].ip_address
}

output "external_ip" {
  description = "External (NAT) IP address of the VM (empty if NAT is disabled)"
  value       = yandex_compute_instance.this.network_interface[0].nat_ip_address
}

output "secondary_disk_id" {
  description = "ID of the attached secondary disk"
  value       = yandex_compute_disk.secondary.id
}

output "secondary_disk_name" {
  description = "Name of the attached secondary disk"
  value       = yandex_compute_disk.secondary.name
}
