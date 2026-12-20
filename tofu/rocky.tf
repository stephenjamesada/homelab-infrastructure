resource "libvirt_domain" "rocky" {
  name = "rocky-ipa"
  metadata = {
    xml = <<-XML
    <libosinfo:libosinfo xmlns:libosinfo="http://libosinfo.org/xmlns/libvirt/domain/1.0">
      <libosinfo:os id="http://rockylinux.org/rocky/unknown"/>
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
    type_machine = "pc-i440fx-noble-v2"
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
  cpu = {
    mode       = "host-passthrough"
    check      = "none"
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
  devices = {
    emulator = "/usr/bin/qemu-system-x86_64"
    disks = [
      {
        device = "disk"
        driver = {
          name    = "qemu"
          type    = "qcow2"
          discard = "unmap"
        }
        source = {
          file = {
            file = "/var/lib/libvirt/images/rocky-ipa.qcow2"
          }
        }
        target = {
          dev = "hda"
          bus = "ide"
        }
      },
      {
        device = "cdrom"
        driver = {
          name = "qemu"
        }
        target = {
          dev = "hdb"
          bus = "ide"
        }
        read_only = true
      }
    ]
    controllers = [
      {
        type  = "usb"
        index = 0
        model = "ich9-ehci1"
      },
      {
        type  = "usb"
        index = 0
        model = "ich9-uhci1"
        master = {
          start_port = 0
        }
      },
      {
        type  = "usb"
        index = 0
        model = "ich9-uhci2"
        master = {
          start_port = 2
        }
      },
      {
        type  = "usb"
        index = 0
        model = "ich9-uhci3"
        master = {
          start_port = 4
        }
      },
      {
        type  = "pci"
        index = 0
        model = "pci-root"
      },
      {
        type  = "ide"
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
          address = "52:54:00:da:b4:4c"
        }
        model = {
          type = "e1000"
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
          model = {
            name = "isa-serial"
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
        spice = {
          auto_port = true
          listen    = "127.0.0.1"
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
    audios = [
      {
        type = "spice"
        id   = 1
      }
    ]
    videos = [
      {
        model = {
          type    = "qxl"
          ram     = 65536
          vram    = 65536
          vga_mem = 16384
          heads   = 1
          primary = "yes"
        }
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
    mem_balloon = {
      model = "virtio"
    }
  }
}
