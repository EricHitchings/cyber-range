# tools

Python tooling written by hand. This is the code the portfolio is judged on,
so no generated code here: AI reviews it, it does not write it.

Stack: Python 3.13+, `uv` for environments and packaging, `ruff` for lint and
format, `pytest` for tests.

## Planned

### rangectl (phase 1)
Small CLI over the Proxmox API. First command: `rangectl status` lists every
VM with its state, bridge attachments and resource use.

### detection CLI (phase 3)
Takes Sigma rules from `range/detections/` and:

1. Compiles each rule to Splunk, Security Onion's Elastic and Velociraptor.
2. Checks each rule against Velociraptor's Sigma model and flags unmapped fields.
3. Replays recorded telemetry in CI and fails when a rule does not fire.
4. Deploys passing rules and reports ATT&CK coverage.

### alert-triage service (phase 3+)
Consumes alerts, enriches and scores them, opens cases through Shuffle.

## Security checks on this code

The custom Semgrep rules from `range/appsec/semgrep-rules/` and the Trivy
dependency scan run against everything in this folder in CI.
