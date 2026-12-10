resource "proxmox_virtual_environment_container" "Ollama" {
  node_name = "node"
  unprivileged = true

  cpu {
    cores = 4
  }

  memory {
    dedicated = 4096
    swap = 0
  }

  disk {
    datastore_id = "local-lvm"
    size = 20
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
    keyctl = true
  }

  operating_system {
    template_file_id = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
    type = "debian"
  }

  device_passthrough {
    deny_write = false
    gid        = 0
    mode       = "0660"
    path       = "/dev/nvidia-uvm"
    uid        = 0
  }
  device_passthrough {
    deny_write = false
    gid        = 0
    mode       = "0660"
    path       = "/dev/nvidia-uvm-tools"
    uid        = 0
  }
  device_passthrough {
    deny_write = false
    gid        = 0
    mode       = "0660"
    path       = "/dev/nvidiactl"
    uid        = 0
  }
  device_passthrough {
    deny_write = false
    gid        = 0
    mode       = "0660"
    path       = "/dev/nvidia0"
    uid        = 0
  }

  initialization {
    hostname = "Ollama"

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
