# range

The core range (Part A).

| Folder | Tool | Purpose |
|---|---|---|
| `packer/` | Packer | VM templates |
| `tofu/` | OpenTofu | VMs and their wiring on Proxmox |
| `ansible/` | Ansible | Host and service configuration |
| `detections/` | Sigma | Detection rules and their tests |
| `pipeline/` | Vector | Log collection and routing |
| `appsec/` | Semgrep, Trivy, Juice Shop, crAPI | Code review, exploits, CI rules for the AppSec lane |
| `compliance/` | Ansible Lockdown, MITRE SAF | Hardening and the checks that prove it |
