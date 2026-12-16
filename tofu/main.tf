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

# Resource address: libvirt_domain.docker_debian
resource "libvirt_domain" "docker_debian" {
  name                = "debian13"
  memory              = 4194304
  memory_unit         = "KiB"
  current_memory      = 4194304
  current_memory_unit = "KiB"
  vcpu                = 2
  type                = "kvm"

  autostart      = false
  vcpu_placement = "static"
  resource = {
    partition = "/machine"
  }
  on_poweroff = "destroy"
  on_reboot   = "restart"
  on_crash    = "destroy"

  metadata = {
    xml = <<-XML
    <libosinfo:libosinfo xmlns:libosinfo="http://libosinfo.org/xmlns/libvirt/domain/1.0">
      <libosinfo:os id="http://debian.org/debian/13"/>
    </libosinfo:libosinfo>
  XML
  }

  os = {
    type         = "hvm"
    type_arch    = "x86_64"
    type_machine = "pc-q35-noble"
    boot_devices = [
      {
        dev = "hd"
      }
    ]
  }

  features = {
    acpi = true
    apic = {}
    vm_port = {
      state = "off"
    }
  }

  clock = {
    offset = "utc"

    timer = [
      {
        name        = "rtc"
        tick_policy = "catchup"
      },
      {
        name        = "pit"
        tick_policy = "delay"
      },
      {
        name    = "hpet"
        present = "no"
      }
    ]
  }

  cpu = {
    mode  = "host-passthrough"
    check = "none"
  }

  devices = {
    emulator = "/usr/bin/qemu-system-x86_64"
    channels = [
      {
        source = {
          unix = {}
        }
        target = {
          virt_io = {
            name = "org.qemu.guest_agent.0"
          }
        }
      },
      {
        source = {
          spice_vmc = true
        }
        target = {
          virt_io = {
            name = "com.redhat.spice.0"
          }
        }
      }
    ]
    consoles = [
      {
        target = {
          type = "serial"
          port = 0
        }
      }
    ]
    rngs = [
      {
        model = "virtio"
        backend = {
          random = "/dev/urandom"
        }
      }
    ]
    graphics = [
      {
        spice = {
          auto_port = true
          listeners = [
            {
              address = {
                address = "127.0.0.1"
              }
            }
          ]
        }
      }
    ]
    sounds = [
      {
        model = "ich9"
      }
    ]
    inputs = [
      {
        type = "tablet"
        bus  = "usb"
      },
      {
        type = "mouse"
        bus  = "ps2"
      },
      {
        type = "keyboard"
        bus  = "ps2"
      }
    ]
    redir_devs = [
      {
        bus = "usb"
        source = {
          spice_vmc = true
        }
      },
      {
        bus = "usb"
        source = {
          spice_vmc = true
        }
      }
    ]
    controllers = [
      {
        type  = "usb"
        index = 0
        model = "qemu-xhci"
        usb = {
          port = 15
        }
      },
      {
        type  = "pci"
        index = 0
        model = "pcie-root"
      },
      {
        type  = "pci"
        index = 1
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 2
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 3
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 4
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 5
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 6
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 7
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 8
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 9
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 10
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 11
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 12
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 13
        model = "pcie-root-port"
      },
      {
        type  = "pci"
        index = 14
        model = "pcie-root-port"
      },
      {
        type  = "sata"
        index = 0
      },
      {
        type  = "virtio-serial"
        index = 0
      },
      {
        type  = "scsi"
        index = 0
        model = "virtio-scsi"
      }
    ]
    videos = [
      {
        model = {
          type    = "virtio"
          heads   = 1
          primary = "yes"
        }
      }
    ]
    mem_balloon = {
      model = "virtio"
    }
    disks = [
      {
        source = {
          file = {
            file = "/var/lib/libvirt/images/debian13.qcow2"
          }
        }
        driver = {
          name    = "qemu"
          type    = "qcow2"
          discard = "unmap"
        }
        target = {
          dev = "vda"
          bus = "virtio"
        }
      },
      {
        source = {
          file = {
            file = "/var/lib/libvirt/images/debian13-2.qcow2"
          }
        }
        driver = {
          name    = "qemu"
          type    = "qcow2"
          discard = "unmap"
        }
        target = {
          dev = "vdb"
          bus = "virtio"
        }
      }
    ]
    audios = [
      {
        id    = 1
        spice = {}
      }
    ]
    serials = [
      {
        target = {
          type = "isa-serial"
          port = 0
        }
      }
    ]
    watchdogs = [
      {
        model  = "itco"
        action = "reset"
      }
    ]
    interfaces = [
      {
        mac = {
          address = "52:54:00:fd:0b:c8"
        }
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
# resource "libvirt_domain" "gns3vm" {}

# Resource address: libvirt_domain.rocky-ipa
# resource "libvirt_domain" "rocky-ipa" {}

# Resource address: libvirt_domain.opnsense
# resource "libvirt_domain" "opnsense" {}
