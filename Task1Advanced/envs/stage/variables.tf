variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Cloud Folder ID"
  type        = string
}

variable "zone" {
  description = "Availability zone"
  type        = string
  default     = "ru-central1-a"
}

variable "vm_name" {
  description = "Name of the VM"
  type        = string
}

variable "cores" {
  description = "Number of CPU cores"
  type        = number
}

variable "memory" {
  description = "RAM in GB"
  type        = number
}

variable "core_fraction" {
  description = "Baseline performance for a core as a percent"
  type        = number
  default     = 100
}

variable "boot_disk_image_id" {
  description = "Image ID for the boot disk"
  type        = string
}

variable "boot_disk_size" {
  description = "Boot disk size in GB"
  type        = number
  default     = 10
}

variable "boot_disk_type" {
  description = "Boot disk type"
  type        = string
  default     = "network-hdd"
}

variable "secondary_disk_size" {
  description = "Size of the secondary data disk in GB"
  type        = number
}

variable "secondary_disk_type" {
  description = "Secondary disk type"
  type        = string
  default     = "network-hdd"
}

variable "subnet_id" {
  description = "Subnet ID to attach the VM"
  type        = string
}

variable "nat" {
  description = "Enable public IP via NAT"
  type        = bool
  default     = false
}

variable "ssh_key" {
  description = "Public SSH key"
  type        = string
}

variable "username" {
  description = "Username for SSH access"
  type        = string
  default     = "ubuntu"
}

variable "preemptible" {
  description = "Whether the VM is preemptible"
  type        = bool
  default     = false
}

variable "environment" {
  description = "Environment name (dev, stage, prod)"
  type        = string
}
