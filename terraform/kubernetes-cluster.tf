locals {
  kubernetes-cluster = {
    kube-node1 = {vm_id = 2000, cores = 4, memory = 8192, storage = 60, vlan_id = 100, ip = "192.168.1.1/24", gateway = "192.168.1.1"}
    kube-node2 = {vm_id = 2001, cores = 4, memory = 8192, storage = 60, vlan_id = 100, ip = "192.168.1.1/24", gateway = "192.168.1.1"}
    kube-node3 = {vm_id = 2002, cores = 4, memory = 8192, storage = 60, vlan_id = 100, ip = "192.168.1.1/24", gateway = "192.168.1.1"}
  }
}

resource "proxmox_virtual_environment_vm" "Kubernetes-Cluster" {
  for_each = local.kubernetes-cluster

  name = each.key
  node_name = var.proxmox_host
  vm_id = each.value.vm_id

  startup {
    order = 1
    up_delay = 30
    down_delay = 30
  }
  
  initialization {
    user_account {
      username = "debian"
      keys = [trimspace(local.common_ssh_key)]
    }

    ip_config {
      ipv4 {
        address = each.value.ip
        gateway = each.value.gateway
      }


    }

    dns {
      domain = "internal"
      servers = ["192.168.1.1", "1.1.1.1"]
    }
  }

  clone {
    vm_id = 1 
    full  = true
  }

  disk {
    datastore_id = "local-lvm"
    interface = "scsi1"
    iothread = true
    discard = "on"
    size = each.value.storage
    cache        = "writeback" # Enables host RAM write-back caching
    ssd          = true        # Emulates an SSD if backed by flash storage`
  }

  memory {
    dedicated = each.value.memory
  }

  cpu {
    cores = each.value.cores
    type = "x86-64-v2-AES"
  }

  network_device {
    bridge = "vmbr1"
    model = "virtio"
    vlan_id = each.value.vlan_id
  }
}

