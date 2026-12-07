# tofu

OpenTofu definitions for everything that runs on Proxmox: VMs, their disks
and their network attachments.

Planned layout:

- `modules/vm/` reusable VM definition
- `foundation/` both firewalls
- `platform/` Forgejo, OpenBao, Keycloak, Talos nodes
- `detection/` Security Onion, Splunk, Velociraptor, TheHive, Shuffle
- `customer/` AD, servers, ICS sim

State files and `*.tfvars` are git-ignored. Authenticate to Proxmox with an
API token scoped to a dedicated user, never root's password.
