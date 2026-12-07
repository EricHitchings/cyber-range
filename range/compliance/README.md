# compliance

Hardening and the checks that prove it.

- `baseline/` custom CINC Auditor profile for rules specific to this range
- STIG hardening uses Ansible Lockdown roles, pulled in as dependencies
- STIG verification uses MITRE SAF profiles; results go to Heimdall and Splunk

Waivers live here as files, one per accepted exception, with the reason.

## Pipeline (phase 4)

1. Build a VM from its Packer template.
2. Apply the STIG role with Ansible Lockdown.
3. Scan with the matching SAF profile.
4. Fail the build if the score is below the threshold.
5. Re-scan on a schedule and alert on drift.
