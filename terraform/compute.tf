data "yandex_compute_image" "ubuntu" {
  family = var.image
}

resource "yandex_compute_instance" "web_vm" {
  name               = "web-vm"
  platform_id        = var.platform_id
  zone               = var.zone

  resources {
    core_fraction = var.vm_resources.core_fraction
    cores         = var.vm_resources.cores
    memory        = var.vm_resources.memory
  }

  scheduling_policy {
    preemptible = var.vm_resources.preemptible
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = var.vm_resources.disk_type_vm
      size     = var.vm_resources.disk_size
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.subnet.id
    nat                = var.vm_resources.nat
    security_group_ids = [yandex_vpc_security_group.web_sg.id]
  }

  metadata = {
    user-data = templatefile("${path.module}/cloud-init.yaml", {
      ubuntu_user    = var.ubuntu_user
      ssh_public_key = trimspace(var.ssh_public_key)
    })
    ssh-keys = "${var.ubuntu_user}:${trimspace(var.ssh_public_key)}"
  }
}
