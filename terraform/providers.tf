terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.220.0"
    }
  }

  backend "s3" {

    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }

    bucket  = "net-hw-bucket"
    key     = "fp/terraform.tfstate"
    region  = "ru-central1"
    encrypt = false
    
    use_lockfile = true
    use_path_style = true
    
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}

provider "yandex" {
  service_account_key_file = file("~/.authorized_key.json")
  cloud_id                 = var.cloud_id
  folder_id                = var.folder_id
  zone                     = var.zone
}
