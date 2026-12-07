# ansible

Configuration for the Proxmox host and for the VMs once OpenTofu has created
them.

- `host/` the Proxmox host itself (bridges, storage, API user)
- `roles/` one role per service, added as each is built

## First task (write this by hand)

`host/templates/interfaces.j2` is the target bridge config. Write a playbook
`host/bridges.yml` that:

1. Backs up `/etc/network/interfaces` on the host.
2. Renders the template to `/etc/network/interfaces`.
3. Runs `ifreload -a` only when the file changed (use a handler).

Copy `host/vars.example.yml` to `host/vars.yml` (git-ignored) and fill in the
real values first. Run with `--check --diff` before applying for real, and
keep an iLO console open in case management networking drops.
