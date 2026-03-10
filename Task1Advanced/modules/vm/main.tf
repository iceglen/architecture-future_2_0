# --- Secondary (data) disk ---
resource "yandex_compute_disk" "secondary" {
  name = "${var.vm_name}-data-disk"
  size = var.secondary_disk_size
  type = var.secondary_disk_type
  zone = var.zone

  labels = merge(var.labels, {
    environment = var.environment
  })
}

# --- Compute Instance ---
resource "yandex_compute_instance" "this" {
  name        = var.vm_name
  platform_id = var.platform_id
  zone        = var.zone

  allow_stopping_for_update = var.allow_stopping_for_update

  resources {
    cores         = var.cores
    memory        = var.memory
    core_fraction = var.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = var.boot_disk_image_id
      size     = var.boot_disk_size
      type     = var.boot_disk_type
    }
  }

  secondary_disk {
    disk_id     = yandex_compute_disk.secondary.id
    auto_delete = true
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.nat
  }

  metadata = {
    ssh-keys = "${var.username}:${var.ssh_key}"
  }

  scheduling_policy {
    preemptible = var.preemptible
  }

  labels = merge(var.labels, {
    environment = var.environment
  })
}
