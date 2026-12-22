resource "libvirt_volume" "debian13_base" {
  name = "debian13-test.qcow2"
  pool = "images"

  target = {
    format = {
      type = "qcow2"
    }
  }

  create = {
    content = {
      url = "file:///var/lib/libvirt/packer/templates/debian13/debian13-packer"
    }
  }
}
