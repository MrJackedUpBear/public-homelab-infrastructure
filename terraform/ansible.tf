locals {
  common_ssh_key = file("/etc/ssh/key.pub")
 
  all_lxcs = {
    acme = proxmox_virtual_environment_container.ACME
    dtt = proxmox_virtual_environment_container.DTT
    haProxy = proxmox_virtual_environment_container.HAProxy
  }

  gpu_lxcs = {
    ollama = proxmox_virtual_environment_container.Ollama
    arm = proxmox_virtual_environment_container.ARM
    jf-transcoder = proxmox_virtual_environment_container.JF-Transcoder
  }


}

resource "local_file" "ansible_inventory" {
  content = <<-EOT
    all:
      children:
       all_lxc:
          hosts:
            %{ for name, lxc in local.all_lxcs }
            ${name}:
              ansible_host: ${split("/", lxc.initialization[0].ip_config[0].ipv4[0].address)[0]}
              ansible_user: root
              ansible_ssh_private_key_file: /etc/actions-runner/github_actions_deploy_key
            %{ endfor }
          children:
            gpu_lxc:
              hosts:
                %{ for name, lxc in local.gpu_lxcs }
                ${name}:
                  ansible_host: ${split("/", lxc.initialization[0].ip_config[0].ipv4[0].address)[0]}
                  ansible_user: root
                  ansible_ssh_private_key_file: /etc/actions-runner/github_actions_deploy_key
                %{ endfor }
  EOT
  filename = "${path.module}/../ansible/inventory.yml"
}

