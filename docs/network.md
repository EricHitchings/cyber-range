# Network layout

## Physical NICs to bridges

| NIC | Bridge | Purpose |
|---|---|---|
| nic0 | vmbr0 | Management / out-of-band (home LAN, 192.168.68.0/22) |
| nic1 | vmbr1 | SOC firewall WAN uplink |
| nic2 | vmbr2 | Customer firewall WAN uplink |
| nic3 | none | Spare |

NIC names confirmed on the host with `ip -br link` (Proxmox 9 names them `nicN`).
All bridges are managed by the bridges playbook (range/ansible/host/bridges.yml). Edit the template not the host.

Three server NICs and the iLO port are cabled to a TP-Link TL-SG108E smart
switch (VLAN-capable), which uplinks to the home router.

## Home LAN addresses (192.168.68.0/22, gateway 192.168.68.1)

| Device | Address |
|---|---|
| Proxmox host (vmbr0) | 192.168.68.50 |
| iLO | 192.168.68.91 |
| TL-SG108E switch management | 192.168.68.124 |

## Internal bridges (no physical port)

| Bridge | Network | Purpose |
|---|---|---|
| vmbr10 | 172.16.0.0/16 | SOC LAN, carved into /24s |
| vmbr20 | 10.0.0.0/8 | Customer LAN, carved into subnets |
| vmbr30 | 192.168.100.0/30 | Transit between the two firewalls |

## Planned subnets

SOC LAN (172.16.0.0/16): threat emulation, SOC tools, platform services.
Customer LAN (10.0.0.0/8): server admin, DMZ, general servers, SCADA/ICS,
Kubernetes tenant.

Exact /24 assignments get filled in here as each one is built.

## Firewalls

Two OPNsense VMs. Each is the DHCP server and gateway for its own LAN.

| VM | WAN | LAN | Transit |
|---|---|---|---|
| soc-fw | vmbr1 | vmbr10 | vmbr30 |
| cust-fw | vmbr2 | vmbr20 | vmbr30 |
