variable "cloud_id" {
  type    = string
}

variable "folder_id" {
  type    = string
}

variable "service_account" {
  type    = string
}

variable "ubuntu_user" {
  type = string
}

variable "ssh_public_key" {
  type = string
}

variable "cidr_subnet" {
  type        = list(string)
  default     = ["10.10.0.0/24"]
}

variable "image" {
  type        = string
  default     = "ubuntu-2204-lts"
}

variable "platform_id" {
  type        = string
  default     = "standard-v3"
}

variable "zone" {
  type        = string
  default     = "ru-central1-d"
}

variable "vm_resources" {
  type = object({
    cores         = number
    memory        = number
    disk_size     = number
    core_fraction = number
    preemptible   = bool
    disk_type_vm  = string
    nat           = bool
  })
  default = {
    cores         = 2
    memory        = 2
    disk_size     = 15
    core_fraction = 20
    preemptible   = true
    disk_type_vm  = "network-hdd"
    nat           = true
  }
}

variable "db_config" {
  type = object({
    environment  = string
    version      = string
    preset_id    = string
    disk_type    = string
    disk_size    = number
    db_name      = string
    db_user      = string
  })
  default = {
    environment  = "PRESTABLE"
    version      = "8.0"
    preset_id    = "s2.micro"
    disk_type    = "network-hdd"
    disk_size    = 10
    db_name      = "app_db"
    db_user      = "app_user"
  }
}
