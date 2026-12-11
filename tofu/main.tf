terraform {
  required_providers {
    libvirt = {
      source = "dmacvicar/libvirt"
    }
  }
}

provider "libvirt" {
  uri = "qemu:///system"
}

resource "libvirt_domain" "docker-debian" {
  name        = "debian13"
  memory      = 4096
  memory_unit = "MiB"
  vcpu        = 2
  type        = "kvm"
}
resource "libvirt_domain" "gns3vm" {}
resource "libvirt_domain" "rocky-ipa" {}
resource "libvirt_domain" "opnsense" {}
