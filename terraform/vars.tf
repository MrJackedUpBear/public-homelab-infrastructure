variable "proxmox_host" {
  default = "node"
}

variable "api_url" {
  type = string
  description = "api url"
  sensitive = true
}

variable "proxmox_username" {
  type = string
  description = "Proxmox username"
  sensitive = true
}

variable "proxmox_password" {
  type = string
  description = "Proxmox password"
  sensitive = true
}
