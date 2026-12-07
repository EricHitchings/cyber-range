# cyber-range

An on-prem cyber range run like a cloud. Every VM, firewall rule and detection
lives in this repo and deploys through a pipeline. Nothing is clicked into
existence.

**Status:** Phase 1 (foundation as code) in progress.

## What this is

A CPT-style SOC range on a single Proxmox host, with a simulated customer
network to attack and defend, an AWS annex, and a separate AI enclave.

| Folder | What lives there |
|---|---|
| `range/` | Core range: images, infrastructure, config, detections, log pipeline |
| `ai-enclave/` | Model serving, target AI apps, AI-specific detections (separate track) |
| `aws/` | The AWS annex: IAM, VPN to the range, CloudTrail, budget kill-switch |
| `tools/` | Hand-written Python tooling (detection-as-code CLI, triage service) |
| `scenarios/` | Attack scenarios: how to run them, what should fire, writeups |
| `docs/` | Decisions, network layout, roadmap |

## Design rules

1. High automation, low manpower.
2. Airgap-compatible: the range must work with the uplinks pulled.
3. No secrets in git. Ever. `gitleaks` runs on every commit.
4. Reproducible: the host config and every VM rebuild from this repo.

See `docs/roadmap.md` for the build order and `docs/decisions.md` for why
each tool was picked.
