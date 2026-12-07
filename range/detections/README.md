# detections

Sigma rules, one file per rule, organized by ATT&CK tactic.

The detection CLI in `tools/` compiles each rule to Splunk, Security Onion's
Elastic and Velociraptor, and CI replays recorded attack telemetry against
them. A rule that does not fire on its test data fails the build.

- `rules/` the Sigma rules
- `tests/` recorded telemetry each rule must fire on
