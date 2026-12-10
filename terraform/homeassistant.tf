resource "proxmox_virtual_environment_vm" "HomeAssistant" {
  name = "HomeAssistant"
  node_name = "node"
  scsi_hardware = "pvscsi"
  bios = "ovmf"

  agent {
    enabled = true
  }

  cpu {
    cores = 4
    type = "x86-64-v2-AES"
  }

  memory {
    dedicated = 15192
  }

  efi_disk {
    datastore_id      = "local-lvm"
    file_format       = "raw"
    pre_enrolled_keys = true
    type              = "4m"
  }

  disk {
    datastore_id = "local-lvm"
    size = 32
    interface = "sata0"
  }

  network_device{
    bridge = "vmbr1"
    vlan_id = "100"
  }

  #  initialization {
  # datastore_id = "local-lvm"
  # 
  # ip_config {
  #   ipv4 {
  #     address = "192.168.1.1"
  #     gateway = "192.168.1.1"
  #   }
  # }
  #}
}
