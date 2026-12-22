# Roadmap

Phases 1-3 plus one published scenario is the minimum credible portfolio.
Everything after that is depth.

## Phase 1: Foundation as code
- [x] WSL control station: git, uv, pre-commit, Ansible, OpenTofu, Packer
- [x] This repo public on GitHub with gitleaks enforced
- [x] NVMe fast pool created and added to Proxmox
- [x] Proxmox updated on the no-subscription repo (kernel 7.0.14-32-pve)
- [x] Host access locked down: named admin with 2FA, SSH keys only, root as break-glass
- [x] Admin remote access: Tailscale on the host, routes limited to iLO and the switch, no port forwards
- [x] Host bridges applied by Ansible (first playbook, written by hand)
- [ ] Packer templates: Debian base, OPNsense
- [ ] OpenTofu: both firewalls up, transit routing verified
- [ ] First Python tool: `rangectl status` (talks to the Proxmox API)
- [ ] Range baseline profile: first custom compliance checks (no password SSH, no default credentials), run with CINC Auditor

## Phase 2: Platform
- [ ] Forgejo with runners, push-mirrored to GitHub
- [ ] OpenBao
- [ ] Keycloak (Forgejo and Argo CD first; trainee logins added in phase 3A)
- [ ] Talos cluster, Cilium, Argo CD

## Phase 2A: AppSec lane
Starts once phase 2 is up. The last three items wait on phase 3.
- [ ] `targets` cluster: single-node Talos on its own customer-LAN segment, default-deny policy
- [ ] Kali attack node on the threat-emulation subnet
- [ ] Optional: physical Kali mini PC on the spare NIC (`nic3`, its own bridge) as an external attacker; never holds admin keys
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

## Phase 3A: Remote analyst access
Starts once the firewalls, Keycloak and phase 3 are up. Separate from the admin path: users land inside the range and never see the hypervisor, iLO or the home LAN.
- [ ] Analyst workstation template (Packer), one VM per seat from a single OpenTofu variable
- [ ] Apache Guacamole on the SOC LAN, login through Keycloak with MFA
- [ ] Public entry point in the AWS annex; OPNsense dials out to it over a site-to-site tunnel, so the home IP is never published
- [ ] Firewall rules: Guacamole reaches analyst workstations only; verified by a test from a trainee session
- [ ] Session recording on, and trainee logins shipped to Splunk
- [ ] Runbook: add a trainee, remove a trainee, reset a seat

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
- AWS annex (`aws/`): start once phase 1 is done; hosts the phase 3A entry point
- AI enclave (`ai-enclave/`): depends on phases 1-3; a laptop with an NVIDIA GPU covers CUDA-only tooling
