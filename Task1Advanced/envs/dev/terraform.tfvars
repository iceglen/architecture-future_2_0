# =============================================
# DEV environment configuration
# =============================================

cloud_id  = "b1gXXXXXXXXXXXXXXXXX"
folder_id = "b1gYYYYYYYYYYYYYYYYY"
zone      = "ru-central1-a"

vm_name     = "dev-vm"
environment = "dev"

# Minimal resources for development
cores          = 2
memory         = 2
core_fraction  = 20

boot_disk_image_id = "fd8XXXXXXXXXXXXXXXXX"  # Ubuntu 22.04 LTS
boot_disk_size     = 10
boot_disk_type     = "network-hdd"

secondary_disk_size = 10
secondary_disk_type = "network-hdd"

subnet_id = "e9bXXXXXXXXXXXXXXXXX"
nat       = true

ssh_key  = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAXXXXXXXXXXXXXXXXXXXXXXXX user@dev"
username = "ubuntu"

preemptible = true
