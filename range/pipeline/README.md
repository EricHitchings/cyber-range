# pipeline

Vector configuration.

- `agent/` runs on each host, ships local logs to the aggregator
- `aggregator/` receives, parses, trims and routes

Routing plan: endpoint, firewall, Kubernetes audit, eBPF and CloudTrail logs
go to Splunk. Security Onion keeps its own Zeek and Suricata data; a copy of
Suricata alerts and selected Zeek logs (conn, dns, http) is forked to Splunk.

Every transform gets a unit test (`vector test`), run in CI.
