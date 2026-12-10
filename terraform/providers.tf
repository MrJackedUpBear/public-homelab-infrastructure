terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.113"
    }
  }

  cloud {
    organization = "mrjackedupbear-homelab"
    workspaces {
      name = "homelab-infrastructure"
    }
  }
}

provider "proxmox"{
  endpoint = var.api_url
  username = var.proxmox_username
  password = var.proxmox_password
  insecure = true
}
