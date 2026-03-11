variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
}

variable "platform_id" {
  description = "Platform ID for the VM (e.g. standard-v1, standard-v3)"
  type        = string
  default     = "standard-v3"
}

variable "zone" {
  description = "Availability zone for the VM and disk"
  type        = string
  default     = "ru-central1-a"
}

variable "cores" {
  description = "Number of CPU cores"
  type        = number
}

variable "memory" {
  description = "Amount of RAM in GB"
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
  description = "Size of the boot disk in GB"
  type        = number
  default     = 10
}

variable "boot_disk_type" {
  description = "Type of the boot disk (network-hdd, network-ssd)"
  type        = string
  default     = "network-hdd"
}

variable "secondary_disk_size" {
  description = "Size of the secondary (data) disk in GB"
  type        = number
}

variable "secondary_disk_type" {
  description = "Type of the secondary disk (network-hdd, network-ssd)"
  type        = string
  default     = "network-hdd"
}

variable "subnet_id" {
  description = "ID of the subnet to attach the VM to"
  type        = string
}

variable "nat" {
  description = "Whether to assign a public IP address via NAT"
  type        = bool
  default     = false
}

variable "ssh_key" {
  description = "Public SSH key for access to the VM"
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

variable "allow_stopping_for_update" {
  description = "Allow stopping the VM to apply updates"
  type        = bool
  default     = true
}

variable "environment" {
  description = "Environment name (dev, stage, prod)"
  type        = string
}

variable "labels" {
  description = "A map of labels to assign to resources"
  type        = map(string)
  default     = {}
}
