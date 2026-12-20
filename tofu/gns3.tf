resource "libvirt_domain" "gns3" {
  name = "GNS3-VM"
  metadata = {
    xml = <<-XML
    <libosinfo:libosinfo xmlns:libosinfo="http://libosinfo.org/xmlns/libvirt/domain/1.0">
      <libosinfo:os id="http://ubuntu.com/ubuntu/24.04"/>
    </libosinfo:libosinfo>
  XML
  }
  memory              = 4194304
  memory_unit         = "KiB"
  current_memory      = 4194304
  current_memory_unit = "KiB"
  vcpu                = 2
  type                = "kvm"
  on_poweroff         = "destroy"
  on_reboot           = "restart"
  on_crash            = "destroy"
  autostart = true

  resource = {
    partition = "/machine"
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
    disks = [
      {
        driver = {
          name = "qemu"
          type = "qcow2"
        }
        source = {
          file = {
            file = "/var/lib/libvirt/images/GNS3 VM-disk001.qcow2"
          }
        }
        target = {
          dev = "vda"
          bus = "virtio"
        }
      },
      {
        driver = {
          name = "qemu"
          type = "qcow2"
        }
        source = {
          file = {
            file = "/var/lib/libvirt/images/GNS3 VM-disk002.qcow2"
          }
        }
        target = {
          dev = "vdb"
          bus = "virtio"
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
      }
    ]
    interfaces = [
      {
        mac = {
          address = "52:54:00:48:b7:89"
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
    serials = [
      {
        target = {
          type = "isa-serial"
          port = 0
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
    graphics = [
      {
        type = "vnc"
        vnc = {
          auto_port = true
          listen    = "0.0.0.0"
          listeners = [
            {
              address = {
                address = "0.0.0.0"
              }
            }
          ]
        }
      }
    ]
    audios = [
      {
        type = "none"
        id   = 1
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
    watchdogs = [
      {
        model  = "itco"
        action = "reset"
      }
    ]
    mem_balloon = {
      model = "virtio"
    }
    rngs = [
      {
        model = "virtio"
        backend = {
          random = "/dev/urandom"
        }
      }
    ]
  }
}
