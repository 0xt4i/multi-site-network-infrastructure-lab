# Ansible worksheets

Use these files during [Milestone 07](../milestones/07-ansible-automation/README.md).

| Starter file | Implementation task |
| --- | --- |
| [inventory.example.ini](inventory.example.ini) | Define controller-reachable management endpoints and required connection variables in a private inventory |
| [playbooks/backup.yml](playbooks/backup.yml) | Collect both Junos configurations and write recoverable, private backup files |
| [playbooks/validate.yml](playbooks/validate.yml) | Collect BGP and route state and assert expected sourced reachability |

Create a local inventory such as `ansible/inventory.ini` and store secrets separately. Decide which collection, dependencies, and Ansible core versions you need for your lab, then record them in the [environment plan](../docs/environment-plan.md). Save raw outputs under an ignored `private/`, `artifacts/`, or `backups/` directory and publish sanitized results in [Ansible evidence](../evidence/ansible/README.md).
