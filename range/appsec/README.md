# appsec

The AppSec lane: read code, judge exploitability, prove it, then turn each
finding into a CI rule and a detection.

Why it exists: staff-level detection and response roles screen on reading
production code and judging whether a bug is exploitable. The rest of this
repo covers cloud, Kubernetes, infrastructure as code and tooling. This lane
covers code review.

No new hardware. Everything here is VMs and workloads on the existing host.

## Targets

| App | Stack | Why |
|---|---|---|
| OWASP Juice Shop | Node.js, TypeScript | Broad web bug classes in a modern JS codebase |
| crAPI | Microservices in Python, Go and Java | API bugs (BOLA, mass assignment, JWT, SSRF) across three languages |

DVWA is left out on purpose: it is PHP, the bugs are textbook, and it adds
nothing the two above do not cover.

## Isolation

Deliberately vulnerable apps do not share a cluster with Forgejo, OpenBao and
Keycloak. They run on a separate single-node Talos cluster (`targets`) on its
own customer-LAN segment, deployed by the same Argo CD. This cluster is the
seed of the phase 4 Kubernetes tenant.

Rules for the segment:

- Inbound only from the Kali attack node and the SOC tools subnet.
- No outbound except DNS and log shipping to the Vector aggregator.
- No route to the management network or the platform cluster API.
- Default-deny Cilium network policy inside the cluster.
- Pods run without a service account token unless they need one.

## Workflow, per finding

1. **Read cold.** Review the source by hand before running any scanner or
   asking an AI. Note the file, the line, and why it looks wrong.
2. **Judge exploitability.** Write down preconditions, reachability, impact
   and what would stop it, before touching the running app.
3. **Prove it.** Exploit it from the Kali node. Keep the script.
4. **Write the rule.** A custom Semgrep rule that catches the bug, with a
   test file showing a true positive and a safe variant that must not match.
5. **Write the detection.** A Sigma rule in `range/detections/` for the
   attack as it appears in the logs, plus the recorded telemetry as its test.
6. **Record it.** One file in `findings/`, from the template.

Steps 1 to 3 and 6 are written by hand. AI reviews the write-up afterwards;
it does not find the bugs.

## Scope cap

Five findings per app, fully worked through all six steps. That is ten
findings total. Depth over coverage: this is not a run at every Juice Shop
challenge.

## Real code

Planted bugs are easier to spot than real ones, so the lane also includes
three patch-diff reviews of real CVEs in open-source software this range
runs (candidates: Forgejo, Keycloak, Grafana). For each one: read the fix
commit, explain the root cause, judge exploitability, and reproduce it
against the vulnerable version where that is practical.

## CI

Runs in Forgejo on every push and pull request:

| Check | Tool | Fails the build on |
|---|---|---|
| Static analysis | Semgrep with the custom rules here plus a pinned, vendored baseline ruleset | Any high-severity match |
| Rule tests | `semgrep --test` | Any custom rule that misses its true positive or flags its safe variant |
| Dependencies | Trivy in filesystem mode | Known-exploited or critical vulnerabilities |
| Secrets | gitleaks | Any finding |

Rulesets are pinned and stored in the repo so the pipeline works airgapped.

The same rules run against this repo's own Python services in `tools/`
(the detection CLI and the triage service) once they exist.

## Layout

- `targets/` Argo CD applications and network policy for Juice Shop and crAPI
- `findings/` one write-up per finding, from `TEMPLATE.md`
- `exploits/` proof-of-exploit scripts, run from the Kali node
- `semgrep-rules/` custom rules and their test files

## Done when

- [ ] Ten findings worked end to end
- [ ] Three real-CVE patch reviews written
- [ ] Custom rules pass their tests and run in CI
- [ ] The rules have been run against the Python services in `tools/`
- [ ] Each attack has a Sigma detection that fires on its recorded telemetry
- [ ] One write-up published under `scenarios/`
