resource "proxmox_virtual_environment_container" "DTT" {
  node_name = "node"
  unprivileged = true

  cpu {
    cores = 1
  }

  memory {
    dedicated = 2048
    swap = 0
  }

  disk {
    datastore_id = "local-lvm"
    size = 5
  }

  network_interface {
    name = "eth0"
    bridge = "vmbr1"
    vlan_id = "100"
  }

  console {
    enabled   = true
    tty_count = 2
    type      = "tty"
  }

  features {
    nesting = true
    keyctl = false
  }

  operating_system {
    template_file_id = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
    type = "debian"
  }

  initialization {
    hostname = "DTT"

    ip_config {
      ipv4 {
        address = "192.168.1.1/24"
        gateway = "192.168.1.1"
      }
    }
  }

  lifecycle {
    ignore_changes = [
      operating_system[0].template_file_id
    ]
  }
}
