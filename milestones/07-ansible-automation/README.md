# Milestone 07 · Ansible Automation

## Learning objectives

Build an inventory manually and use Ansible to collect Junos state, back up configurations, and validate network behavior repeatably.

## Prerequisite knowledge

Milestones 01–06, basic YAML and inventory syntax, SSH host identity verification, privileges, and CLI-based BGP and reachability checks.

## Architecture context

Reuse an existing Linux environment as the controller. Give it a documented management path to both SRXs and define separately where each data-plane probe originates. [Ansible NETCONF platform documentation](https://docs.ansible.com/projects/ansible/latest/network/user_guide/platform_netconf_enabled.html)

## Key networking concepts

Inventory grouping, NETCONF transport, RPCs and structured results, host key trust, credentials, read-only operations, assertions, and idempotency.

## Manual implementation tasks

1. Choose a controller and record Ansible, collection, and dependency versions. Create your private inventory from the [inventory comments](../../ansible/inventory.example.ini).
2. Establish and verify NETCONF reachability and authentication using a narrowly scoped lab account. Confirm device identity for both hosts.
3. Build the [backup playbook](../../ansible/playbooks/backup.yml) yourself. Decide how to identify each backup, protect its contents, and handle repeated runs.
4. Collect device facts plus BGP and route state. Build the [validation playbook](../../ansible/playbooks/validate.yml) with assertions for expected peers, prefixes, and sourced site-to-site reachability.
5. Run both playbooks twice against the same lab state. Compare device state and file results, accounting for any intentional backup versioning.
6. Cause a controlled validation failure in the lab, record the output and exit status, then restore and rerun the checks.

## Questions before configuring

- Which automation operations require write permissions on the controller or on the SRX?
- How will the controller reach each SRX if site-to-site data-plane traffic fails?
- Which facts are authoritative for peer state and the active route?
- Which node will originate each remote-host probe, and what would a successful management-only probe demonstrate?
- What should happen on a second run when the input state has stayed the same?

## Expected behavior

Both SRXs are independently reachable for management. Backups save under distinguishable private paths, and assertions evaluate actual peer, route, and connectivity state. A known fault produces a meaningful failure. Repeated runs leave the device configurations unchanged.

## Verification checklist

- [ ] The inventory contains both devices and credentials stay private.
- [ ] NETCONF access and device identity are verified for both SRXs.
- [ ] Private backups exist for both devices and can be associated with a run.
- [ ] Validation checks the planned peers and prefixes and uses meaningful probe sources.
- [ ] Second-run differences are accounted for and no unintended device changes occur.
- [ ] A controlled fault is detected and the restored state passes.

## Common troubleshooting scenarios

- The controller can reach a host but NETCONF fails. Inspect the selected interface, service, transport, and client dependencies.
- Authentication succeeds but state collection fails. Check account authorization and collection compatibility.
- An assertion passes while a LAN host is unreachable. Check probe source and what the assertion actually compared.

## Evidence to capture

Record sanitized play summaries and assertions, controller and dependency versions, backup names or checksums without contents, and pass/fail reruns in [Ansible evidence](../../evidence/ansible/README.md).

## Completion criteria

- [ ] Learner-written backup and validation playbooks cover both sites, expose an intentional failure, and produce repeatable results without unintended device changes.
