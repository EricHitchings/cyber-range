# aws

The AWS annex: a remote tenant of the range, managed by the same OpenTofu.

Build order:

1. Account baseline: no root usage, MFA, an admin role, CloudTrail on.
2. Budget with actions that stop spend at the cap, not only alerts.
3. Site-to-site VPN from the customer firewall to a VPC.
4. CloudTrail to Vector to Splunk.
5. CI authenticates with short-lived OIDC tokens. No stored access keys.
6. Keycloak federated into AWS.
7. On-demand GPU instance (start, use, auto-stop). Request the GPU quota
   increase early.

No access keys, account IDs or state files in git.
