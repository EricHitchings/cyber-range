# Decisions

One line per decision, with the reason. Add to this whenever a choice is made
so future-me knows why.

## Hardware

| Decision | Reason |
|---|---|
| Single node: HP DL360 Gen9, 2x E5-2697 v4, 512 GB RAM, on 24/7 | Already owned; plenty of capacity |
| Proxmox VE on the 4-HDD ZFS RAID10 (`rpool`) | Existing install; bulk and cold storage |
| One 2 TB NVMe on a PCIe adapter as a separate fast pool | etcd, Splunk hot data, Elastic and databases need fast sync writes |
| Fast pool is a single disk for now, snapshotted nightly to `rpool` | Add a second NVMe as a mirror later (`zpool attach`) |
| No GPU in the rack yet | Local models run on the desktop GPU over the LAN; AWS GPU instances for bursts |
| Second node deferred | Not needed for phases 1-3 |

## Manual one-time steps (not yet in code)

Fast pool, created 2026-11-23 on the NVMe in PCIe slot 1:

```
zpool create -o ashift=12 -o autotrim=on -O compression=lz4 -O atime=off fast /dev/disk/by-id/<nvme-id>
pvesm add zfspool fast --pool fast --content images,rootdir
```

## Tooling

| Layer | Pick | Reason |
|---|---|---|
| Images | Packer | Templates built from code |
| Infrastructure | OpenTofu | Open-source Terraform fork; one tool for Proxmox and AWS |
| Config | Ansible | Agentless, runs from WSL and later from CI |
| Source and CI | Forgejo, mirrored to GitHub | Runners inside the range; works airgapped; also an attack target |
| Kubernetes | Talos on Proxmox VMs, Cilium, Argo CD | API-managed nodes, GitOps deploys |
| Secrets | OpenBao | Open-source Vault fork |
| Identity | Keycloak | Start with Forgejo and Argo CD only |
| Network sensor | Security Onion | Keeps its own Elastic for Zeek and Suricata |
| SIEM | Splunk (10 GB/day Developer license) | Everything except raw sensor data, plus a copy of alerts and key Zeek logs |
| Log pipeline | Vector | Open source, config in git, testable transforms, no phone-home |
| Endpoint | Velociraptor | Native Sigma engine on the endpoint |
| Cases | TheHive Community + Cortex | 2 users, 1 org is enough for a solo lab |
| SOAR | Shuffle | Open source; creates the cases so the case tool is swappable |
| Hardening | Ansible Lockdown | Maintained STIG and CIS roles; not worth rewriting |
| Compliance checks | MITRE SAF (CINC Auditor, Heimdall) | Free, read-only verification with eMASS-format output |
| Static analysis | Semgrep, custom rules plus a pinned baseline | Rules are code, testable, and run offline |
| Dependency scanning | Trivy (filesystem mode) | Already in the stack for image scanning |
| AppSec targets | OWASP Juice Shop, crAPI | Modern JS plus Python, Go and Java API services; DVWA skipped |
| Target isolation | Separate single-node Talos cluster | Vulnerable apps never share a cluster with the platform services |
| Languages | Python and bash | One language done well; Go dropped for now |

## Deferred (build later, then power off)

- ClickHouse as a second Vector destination (data-lake pattern, SQL detections)
- Kafka or Redpanda between collectors and consumers
- OpenTelemetry Collector on the cluster
- Polarity overlay
- Tesla T4 for in-range GPU work

## Rules

- Splunk license file, API keys and passwords never enter this repo.
- No cloud-hosted agent gets standing credentials to Proxmox or the range.
- AWS has budget actions that stop spend, not only alerts.
- Use published STIG content; hand-write only the pipeline and range-specific checks.
- AppSec findings are read cold and written by hand. Scanners and AI come after, as a check.
- Exploit code in this repo targets only deliberately vulnerable apps inside the range.
- Do not run `zpool upgrade` on `rpool` until the current kernel has been stable for a few weeks; it removes the fallback to older kernels.
- Nobody works as root day to day. Named accounts, SSH keys, 2FA on the web UI.
