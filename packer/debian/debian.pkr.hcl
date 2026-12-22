packer {
  required_plugins {
    qemu = {
      source  = "github.com/hashicorp/qemu"
      version = ">= 1.1.8"
    }
  }
}

source "qemu" "debian13" {
  iso_url      = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-generic-amd64.qcow2"
  iso_checksum = "file:https://cloud.debian.org/images/cloud/trixie/latest/SHA512SUMS"

  disk_image = true
  format     = "qcow2"

  output_directory = "/var/lib/libvirt/packer/templates/debian13"
  vm_name          = "debian13-packer"

  accelerator = "kvm"
  headless    = true

  cpus      = 1
  memory    = 1024
  disk_size = "8G"

  communicator         = "ssh"
  ssh_username         = "debian"
  ssh_timeout          = "10m"
  ssh_private_key_file = pathexpand("~/.ssh/id_ed25519")

  cd_content = {
    "meta-data" = file("${path.root}/cloud-init/meta-data.yml")
    "user-data" = templatefile("${path.root}/cloud-init/user-data.yml", {
      ssh_public_key = file(pathexpand("~/.ssh/id_ed25519.pub"))
    })
  }

  cd_label = "cidata"
}

build {
  sources = ["source.qemu.debian13"]

  provisioner "shell" {
    inline = [
      "sudo apt-get update",
      "sudo apt-get install -y qemu-guest-agent curl ca-certificates vim sudo"
    ]
  }

  provisioner "shell" {
    inline = [
      "sudo cloud-init clean --logs --machine-id",
      "sudo rm -f /etc/ssh/ssh_host_*",
      "sudo truncate -s 0 /etc/machine-id"
    ]
  }
}
