terraform {
  backend "s3" {
    bucket = "tfstate"
    key    = "proxmox/vm.tfstate"
    region = "main"

    skip_credentials_validation = true
    skip_region_validation      = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true
    force_path_style            = true

    endpoints = {
      s3 = "http://minio:9000"
    }
  }
}
