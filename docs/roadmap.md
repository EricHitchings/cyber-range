# Roadmap

Phases 1-3 plus one published scenario is the minimum credible portfolio.
Everything after that is depth.

## Phase 1: Foundation as code
- [ ] WSL control station: git, uv, pre-commit, Ansible, OpenTofu, Packer
- [ ] This repo public on GitHub with gitleaks enforced
- [x] NVMe fast pool created and added to Proxmox
- [x] Proxmox updated on the no-subscription repo (kernel 7.0.14-32-pve)
- [x] Host access locked down: named admin with 2FA, SSH keys only, root as break-glass
- [ ] Host bridges applied by Ansible (first playbook, written by hand)
- [ ] Packer templates: Debian base, OPNsense
- [ ] OpenTofu: both firewalls up, transit routing verified
- [ ] First Python tool: `rangectl status` (talks to the Proxmox API)
- [ ] Range baseline profile: first custom compliance checks (no password SSH, no default credentials), run with CINC Auditor

## Phase 2: Platform
- [ ] Forgejo with runners, push-mirrored to GitHub
- [ ] OpenBao
- [ ] Keycloak (Forgejo and Argo CD only)
- [ ] Talos cluster, Cilium, Argo CD

## Phase 2A: AppSec lane
Starts once phase 2 is up. The last three items wait on phase 3.
- [ ] `targets` cluster: single-node Talos on its own customer-LAN segment, default-deny policy
- [ ] Kali attack node on the threat-emulation subnet
- [ ] Juice Shop and crAPI deployed to `targets` through Argo CD
- [ ] Manual code review: five findings per app, each with an exploitability write-up
- [ ] Each finding proven with an exploit from the Kali node
- [ ] Semgrep and Trivy dependency scanning in Forgejo CI, with custom rules for the findings
- [ ] Three patch-diff reviews of real CVEs in software the range runs
- [ ] Custom rules run against the Python services in `tools/` (needs phase 3)
- [ ] Sigma detections for each attack, firing in Splunk (needs phase 3)
- [ ] Write-up published: `scenarios/appsec-code-review-to-detection` (needs phase 3)

## Phase 3: Detection
- [ ] Security Onion
- [ ] Splunk
- [ ] Vector agents and aggregator, routing to Splunk and Security Onion
- [ ] Velociraptor
- [ ] TheHive, Cortex, Shuffle
- [ ] Detection-as-code CLI: Sigma to Splunk, Elastic and Velociraptor, CI-tested

## Phase 4: Customer
- [ ] AD domain controller and member servers
- [ ] ICS/SCADA sim
- [ ] Kubernetes tenant with its own CI/CD pipeline and object storage (grows out of the phase 2A `targets` cluster)
- [ ] STIG automation pipeline: Ansible Lockdown applies, MITRE SAF verifies, build fails below threshold
- [ ] Waivers kept as version-controlled files; scheduled drift scans shipped to Splunk

## Phase 5: Scenarios and writeups
- [ ] Kerberoast to domain admin
- [ ] Poisoned CI pipeline to cluster takeover
- [ ] Container escape
- [ ] From code review to detection (AppSec lane)

## Parallel tracks
- AWS annex (`aws/`): start once phase 1 is done
- AI enclave (`ai-enclave/`): depends on phases 1-3
