resource "proxmox_virtual_environment_file" "cloud_init" {
  content_type = "snippets"
  datastore_id = var.vm_storage
  node_name    = var.vm_node

  source_raw {
    data      = file("${path.module}/cloud-init.yaml")
    file_name = "terraform-cloud-init.yaml"
  }
}

resource "proxmox_virtual_environment_vm" "vm" {
  name      = var.vm_name
  node_name = var.vm_node
  purge_on_destroy = false

  clone {
    vm_id = 9000   # ID шаблона alma-9-template
  }

  agent {
    enabled = true
    timeout = "3m"
  }

  cpu {
    cores = var.vm_cores
  }

  memory {
    dedicated = var.vm_memory
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  # disk {
  #   datastore_id = var.vm_storage
  #   interface    = "scsi0"
  #   size         = 20
  # }

  initialization {
    datastore_id = var.vm_storage
    # user_data_file_id = "local:snippets/terraform-cloud-init.yaml"
    user_data_file_id = proxmox_virtual_environment_file.cloud_init.id
    user_account {
      username = var.vm_user
      password = var.vm_password
      keys     = [var.vm_ssh_key]
    }
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}
