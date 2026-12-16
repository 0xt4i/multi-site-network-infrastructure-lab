# Multi-Site Network Infrastructure Lab | Juniper SRX, BGP, IPsec VPN, Linux & Ansible

This hands-on EVE-NG lab simulates two data center sites connected across an untrusted WAN. The learner builds, tests, and troubleshoots each layer manually before automating configuration backups and validation. The repository contains the design brief, milestone guides, and blank implementation and evidence templates.

**Status** — Scaffold ready. All implementation and lab verification are pending. Published results will describe work performed in a simulated environment.

## Target architecture

| Segment | Address space | Nodes and purpose |
| --- | --- | --- |
| Site A LAN | `10.10.10.0/24` | Ubuntu A and SRX-A, VLAN 10 in the final design, AS `65001` on SRX-A |
| Site B LAN | `10.20.20.0/24` | Ubuntu B and SRX-B, VLAN 20 in the final design, AS `65002` on SRX-B |
| WAN underlay | `198.51.100.0/30` | Isolated Layer 2 transit between both SRX WAN interfaces, using documentation address space |
| IPsec overlay | `169.254.100.0/30` | Proposed point-to-point tunnel subnet for route-based IKEv2/IPsec and eBGP |

Start with untagged LAN links and an EVE-NG Layer 2 WAN network. Move the LANs to 802.1Q in Milestone 06 after verifying static routing and then BGP over the tunnel. An ISP router is an optional later extension. The tunnel range requires a link-local compatibility check before implementation. See the [topology diagram and cabling sheet](topology/README.md) and the [addressing worksheet](docs/addressing-plan.md).

## Technology stack

| Component | Role |
| --- | --- |
| VMware Workstation and EVE-NG Community Edition | Virtualization and isolated network topology on a 24 GB host |
| Two Juniper vSRX nodes running Junos | Security zones, policy enforcement, route-based IPsec, and BGP |
| Two Ubuntu Server guests | LAN endpoints for addressing, routing, VLANs, and traffic tests |
| Ansible and NETCONF | Configuration backups, state collection, and repeatable verification |
| Git and GitHub | Incremental change history and portfolio publication |

Use the [environment planning sheet](docs/environment-plan.md) to size the four-node lab and record compatible image versions. Reuse an existing controller environment for Ansible.

## Learning objectives

- Trace packets across Linux interfaces, Junos security zones, the WAN underlay, and the IPsec overlay.
- Establish eBGP over the VPN and verify advertised, received, and installed routes.
- Migrate each LAN to a tagged VLAN and preserve verified site-to-site reachability.
- Build read-only Ansible workflows for backups and network checks.
- Diagnose reproducible failures, document the reasoning, and publish sanitized evidence.

## Getting started

Open [Milestone 01](milestones/01-eve-ng-environment-setup/README.md) to start the lab. Run the following command from the repository root in Bash if you want a fresh copy of the scaffold.

```bash
bash bootstrap.sh ./multi-site-network-infrastructure-lab
```

The path is relative to the current directory. Use `bash bootstrap.sh .` to fill in missing scaffold files in the current directory. The script preserves existing files and can run from Git Bash, WSL, or Linux.

## Milestone progress

Mark a milestone complete after satisfying its completion criteria and linking actual evidence.

- [ ] [01 · EVE-NG Environment Setup](milestones/01-eve-ng-environment-setup/README.md)
- [ ] [02 · Linux Networking Fundamentals](milestones/02-linux-networking-fundamentals/README.md)
- [ ] [03 · Juniper SRX and Junos](milestones/03-juniper-srx-and-junos/README.md)
- [ ] [04 · IPsec VPN](milestones/04-ipsec-vpn/README.md)
- [ ] [05 · Routing and BGP](milestones/05-routing-and-bgp/README.md)
- [ ] [06 · VLAN and Network Segmentation](milestones/06-vlan-and-network-segmentation/README.md)
- [ ] [07 · Ansible Automation](milestones/07-ansible-automation/README.md)
- [ ] [08 · Troubleshooting and Validation](milestones/08-troubleshooting-and-validation/README.md)
- [ ] [09 · Portfolio and Documentation](milestones/09-portfolio-and-documentation/README.md)

## Repository guide

| Location | Purpose |
| --- | --- |
| [docs/](docs/README.md) | Architecture, addressing, resource planning, and GitHub workflow |
| [topology/](topology/README.md) | Target diagram and EVE-NG link mapping |
| [configurations/](configurations/README.md) | Comment-only Junos and Ubuntu worksheets |
| [ansible/](ansible/README.md) | Inventory and playbook placeholders |
| [scripts/](scripts/README.md) | Space for learner-written utilities |
| [tests/](tests/README.md) | Manual acceptance matrix and test run record |
| [troubleshooting/](troubleshooting/README.md) | Reusable incident reports |
| [evidence/](evidence/README.md) | Evidence collection and publication guidance |
| [learning-notes/](learning-notes/README.md) | Notes on experiments and design decisions |
| [milestones/](milestones/README.md) | Learning sequence and mentoring workflow |

See the [complete repository tree](docs/repository-tree.md) and the [Git initialization, commit strategy, and GitHub push guide](docs/git-workflow.md).

## Project completion checklist

- [ ] Record the as-built topology, interface map, versions, and address plan.
- [ ] Verify both WAN endpoints and local gateways, IKEv2 and IPsec SAs, eBGP, and bidirectional forwarding over the VPN.
- [ ] Verify the final VLAN tags and confirm specified denied traffic still fails.
- [ ] Run configuration backups and validation against both SRX devices. Record results from repeated runs.
- [ ] Record real troubleshooting cases and rerun the acceptance tests after fixes.
- [ ] Publish sanitized configurations, evidence, and limitations. Identify the work as simulated lab experience.
- [ ] Complete the copyright fields in [LICENSE](LICENSE) and review the staged repository before publishing.

## License

[MIT](LICENSE) is the recommended license for original repository material. Third-party images, vendor documentation, and third-party examples remain subject to their respective terms. Obtain device and OS images from authorized sources and keep the image files out of the repository.
