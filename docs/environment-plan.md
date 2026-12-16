# Environment plan

## Memory budget for a 24 GB host

Use one EVE-NG VM in VMware Workstation and four guests within EVE-NG. Build the LANs and WAN with virtual Layer 2 networks. Verify that VMware exposes hardware virtualization to EVE-NG and that the selected vSRX image matches the EVE-NG template. [EVE-NG virtualization requirements](https://www.eve-ng.net/index.php/supported-hardware-and-software-systems/) · [Supported images](https://www.eve-ng.net/index.php/documentation/supported-images/)

| Component | Initial planning allocation | Observed allocation / measured use |
| --- | --- | --- |
| Windows host and VMware overhead | Reserve roughly 8–10 GB outside the EVE-NG allocation | TODO |
| EVE-NG VM | Plan 14–16 GB total, including all four nested guests | VMware configured: 16 GB RAM, 4 vCPU, 120 GB disk; actual use with nodes running: TODO |
| SRX-A and SRX-B | Budget 4 GB each if the selected KVM image and profile support it | TODO |
| Ubuntu A and Ubuntu B | Try 1.5–2 GB each for a minimal preinstalled image if the chosen image meets that budget | TODO |
| EVE-NG services and nested virtualization overhead | Leave the remaining 2–5 GB within the EVE-NG allocation | TODO |

These are planning allocations. Use the requirements of the exact image and installation method, then check memory pressure with all four nodes running and again during captures or automation. Test one vSRX first, then one Ubuntu guest, and add the remaining site after the first pair boots consistently. If installation needs more memory, install one Ubuntu guest at a time before measuring its steady-state needs. [Juniper vSRX KVM requirements](https://www.juniper.net/documentation/us/en/software/vsrx/vsrx-consolidated-deployment-guide/vsrx-kvm/topics/concept/security-vsrx-system-requirement-with-kvm.html)

Reuse WSL, an existing Linux host, or an Ubuntu lab node for the Ansible controller if it has a dedicated management path to both SRXs. Record which path remains reachable during a data-plane outage. Defer the ISP router until the base topology is validated and resource headroom is measured.

## Build inventory

| Item | Version or template | Authorized source or reference | Verification notes |
| --- | --- | --- | --- |
| VMware Workstation Pro | 26H1 | VMware by Broadcom | Installed; version reported by user; record the full build from Help > About if available |
| EVE-NG | 7.4.0-2-PRO | EVE-NG Professional | Installed; VMware allocation: 16 GB RAM, 4 vCPU, 120 GB disk; network adapter: NAT; actual resource use: TODO |
| vSRX / Junos | vSRX3 KVM QCOW2, 21.3R1.9 | TODO: verify authorized source | Image transfer to EVE-NG VM shown in [setup evidence](../evidence/environment/README.md); verify correct image directory, disk filename, permissions, and node boot before marking ready |
| Ubuntu Server image | TODO | TODO | TODO |
| Ansible core and collection | TODO | TODO | TODO |

- [ ] Record virtual CPU allocations and image storage requirements.
- [ ] Record boot time, idle memory, and memory under test.
- [ ] Record EVE console and management network reachability.
- [ ] Record the private storage location for images and learner-owned backups.
