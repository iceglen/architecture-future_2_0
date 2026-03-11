module "vm" {
  source = "../../modules/vm"

  vm_name             = var.vm_name
  platform_id         = "standard-v3"
  zone                = var.zone
  cores               = var.cores
  memory              = var.memory
  core_fraction       = var.core_fraction
  boot_disk_image_id  = var.boot_disk_image_id
  boot_disk_size      = var.boot_disk_size
  boot_disk_type      = var.boot_disk_type
  secondary_disk_size = var.secondary_disk_size
  secondary_disk_type = var.secondary_disk_type
  subnet_id           = var.subnet_id
  nat                 = var.nat
  ssh_key             = var.ssh_key
  username            = var.username
  preemptible         = var.preemptible
  environment         = var.environment
}
