# =============================================
# PROD environment configuration
# =============================================

cloud_id  = "b1gXXXXXXXXXXXXXXXXX"
folder_id = "b1gWWWWWWWWWWWWWWWWW"
zone      = "ru-central1-c"

vm_name     = "prod-vm"
environment = "prod"

# Full resources for production
cores          = 8
memory         = 16
core_fraction  = 100

boot_disk_image_id = "fd8XXXXXXXXXXXXXXXXX"  # Ubuntu 22.04 LTS
boot_disk_size     = 30
boot_disk_type     = "network-ssd"

secondary_disk_size = 50
secondary_disk_type = "network-ssd"

subnet_id = "b0cXXXXXXXXXXXXXXXXX"
nat       = true

ssh_key  = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAXXXXXXXXXXXXXXXXXXXXXXXX user@prod"
username = "ubuntu"

preemptible = false
