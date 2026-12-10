resource "proxmox_virtual_environment_vm" "OPNSense" {
  name = "OPNSense"
  node_name = "servername"
  vm_id = 101
  scsi_hardware = "lsi"
  bios = "seabios"

  cpu {
    cores = 4
    type = "x86-64-v2-AES"
  }

  memory {
    dedicated = 8192
  }

  disk {
    datastore_id = "local-lvm"
    size = 40
    interface = "scsi0"
    iothread = true
  }

  operating_system {
    type = "l26"
  }

  network_device {
    disconnected = false
    firewall     = true
    mac_address  = "BC:24:11:F8:32:30"
    model        = "virtio"
    mtu          = 0
    queues       = 0
    rate_limit   = 0
    trunks       = null
    vlan_id      = 0
  }

  network_device {
    bridge = "vmbr1"
    firewall = true
  }

  #  initialization {
  # datastore_id = "local-lvm"
  # 
  # ip_config {
  #   ipv4 {
  #     address = "10.10.1.2/24"
  #     gateway = "10.10.1.1"
  #   }
  # }
  #}
}
