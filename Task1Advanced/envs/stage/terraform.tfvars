# =============================================
# STAGE environment configuration
# =============================================

cloud_id  = "b1gXXXXXXXXXXXXXXXXX"
folder_id = "b1gZZZZZZZZZZZZZZZZZ"
zone      = "ru-central1-b"

vm_name     = "stage-vm"
environment = "stage"

# Moderate resources for staging
cores          = 4
memory         = 8
core_fraction  = 50

boot_disk_image_id = "fd8XXXXXXXXXXXXXXXXX"  # Ubuntu 22.04 LTS
boot_disk_size     = 20
boot_disk_type     = "network-ssd"

secondary_disk_size = 30
secondary_disk_type = "network-ssd"

subnet_id = "e2lXXXXXXXXXXXXXXXXX"
nat       = true

ssh_key  = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAXXXXXXXXXXXXXXXXXXXXXXXX user@stage"
username = "ubuntu"

preemptible = false
