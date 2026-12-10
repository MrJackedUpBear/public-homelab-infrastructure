# Homelab Configurations
This repository houses the docker-compose.yml and any other configuration files for backup and record. Currently, I am self-hosting bitwarden, cloudflareddns, crafty-server-watcher, crafty, dtt, fireflyiii, haproxy, headscale, jellyfin, mail, pulse, and my personal webistes.

## Bitwarden
I am using something called VaultWarden available as an alternative to self-hosting Bitwarden itself. This allows an easier setup with my reverse proxy. Bitwarden is a password manager for that is more secure and efficient than other options.

## CloudflareDDNS
This is what I have used for the last few years as I have built up my homelab to automatically update my public IP in my Cloudflare DNS. I will transition this to a ddns option inside of my opnsense in the future.

## Crafty-Server-Watcher
Used in combination with the Crafty server to allow a user to start the minecraft game server by just attempting to join.

## Crafty
Minecraft server management application. I host my own personally created modpacks, vanilla servers, and any interesting modpacks I find.

## DTT
A study tool I created for my brother for him to prepare for his BCBA exam.

## FireflyIII
A financial tracking and budgeting application for personal use. I use this with FireflyIII importer and SimpleFin to automate pulling my bank transactions to correctly categorize and budget accordingly.

## HAProxy
Simple config reverse proxy setup. I use this to point front facing subdomains to internal servers on my proxmox server. Bitwarden, Crafty, DTT, Headscale, Jellyfin, and my Websites are all applications that I reverse proxy to from this setup.

## Headscale
Simple zero config VPN based on Tailscale, but self-hosted. Mainly used for internal private applications.

## Jellyfin
Personal media server containing personal home videos for backup and ease-of-access with family.

## Mailserver
Simple internal SMTP mail server for automated emails for internal servers.

## Pulse
Uptime monitor and alerts to ensure proper uptime for critical services I maintain.

## Websites
All personal or simple websites I create or maintain hosted via a NGINX docker container. One example of a website would be my portfolio website highlighting my development experience.
