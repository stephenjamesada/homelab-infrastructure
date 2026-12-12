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

# Resource address: libvirt_domain.docker-debian
resource "libvirt_domain" "docker-debian" {
  name        = "debian13"
  memory      = 4096
  memory_unit = "MiB"
  vcpu        = 2
  type        = "kvm"

  os = {
    type = "hvm"
    type_arch = "x86_64"
    type_machine = "pc-q35-noble"
    boot_devices = ["hd"]
  }

  devices = {
    disks = [
      {
        source = {
          file = {
            file = "/var/lib/libvirt/images/debian13.qcow2"
          }
        }
        target = {
          dev = "vda"
          bus = "virtio"
        }
      }
    ]
    interfaces = [
      {
        model = {
          type = "virtio"
        }
        source = {
          network = {
            network = "opnsense-lan"
          }
        }
      }
    ]
  }
}

# Resource address: libvirt_domain.gns3vm
resource "libvirt_domain" "gns3vm" {}

# Resource address: libvirt_domain.rocky-ipa
resource "libvirt_domain" "rocky-ipa" {}

# Resource address: libvirt_domain.opnsense
resource "libvirt_domain" "opnsense" {}
