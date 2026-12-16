#!/usr/bin/env bash
# Generate the starter files for the multi-site network infrastructure lab.
set -euo pipefail

usage() {
  printf 'Usage: bash bootstrap.sh [target-directory]\n'
  printf 'Defaults to the current directory and preserves existing files.\n'
}

if (( $# > 1 )); then
  usage >&2
  exit 2
fi

if [[ "${1-}" == "--help" || "${1-}" == "-h" ]]; then
  usage
  exit 0
fi

script_directory=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
script_file="$script_directory/$(basename -- "${BASH_SOURCE[0]}")"
target_directory=${1-.}

ensure_directory() {
  local path=$1
  local parent

  if [[ -L "$path" || ( -e "$path" && ! -d "$path" ) ]]; then
    printf 'Cannot use directory path: %s\n' "$path" >&2
    return 1
  fi

  if [[ -d "$path" ]]; then
    return 0
  fi

  parent=$(dirname -- "$path")
  ensure_directory "$parent"
  (CDPATH= cd -- "$parent" && mkdir -p -- "$(basename -- "$path")")
}

write_file() (
  local path=$1
  local temporary_file

  if [[ -L "$path" || ( -e "$path" && ! -f "$path" ) ]]; then
    printf 'Cannot use file path: %s\n' "$path" >&2
    return 1
  fi

  if [[ -f "$path" ]]; then
    return 0
  fi

  # Finish the file before moving it into place. Preserve files created by a
  # concurrent run while this run was writing its temporary copy.
  temporary_file=$(mktemp -- "${path}.XXXXXX")
  trap 'rm -f -- "$temporary_file"' EXIT
  cat > "$temporary_file"
  mv -nT -- "$temporary_file" "$path"
)

ensure_directory "$target_directory"
CDPATH= cd -- "$target_directory"

ensure_directory ansible
ensure_directory ansible/playbooks
ensure_directory configurations
ensure_directory configurations/juniper
ensure_directory configurations/linux
ensure_directory docs
ensure_directory evidence
ensure_directory evidence/ansible
ensure_directory evidence/bgp
ensure_directory evidence/ipsec
ensure_directory evidence/linux
ensure_directory evidence/topology
ensure_directory evidence/troubleshooting
ensure_directory evidence/vlan
ensure_directory learning-notes
ensure_directory milestones
ensure_directory milestones/01-eve-ng-environment-setup
ensure_directory milestones/02-linux-networking-fundamentals
ensure_directory milestones/03-juniper-srx-and-junos
ensure_directory milestones/04-ipsec-vpn
ensure_directory milestones/05-routing-and-bgp
ensure_directory milestones/06-vlan-and-network-segmentation
ensure_directory milestones/07-ansible-automation
ensure_directory milestones/08-troubleshooting-and-validation
ensure_directory milestones/09-portfolio-and-documentation
ensure_directory scripts
ensure_directory tests
ensure_directory topology
ensure_directory troubleshooting

# Starter file contents follow. Quoted delimiters preserve Markdown and shell text.

write_file .gitattributes <<'LAB_STARTER_FILE_01'
*.sh text eol=lf
LAB_STARTER_FILE_01

write_file .gitignore <<'LAB_STARTER_FILE_02'
# Local credentials and secrets
.env
.env.*
secrets/
secrets.*
credentials/
credentials.*
vault-password*
.vault_pass*
*.secret
*.local
*.pem
*.key
*.p12
*.pfx
*.ppk
id_rsa*
id_dsa*
id_ecdsa*
id_ed25519*
.ssh/

# Device working state and generated Ansible artifacts
private/
backups/
artifacts/
*.bak
*.backup
*.orig
*.local.*
*.log
/configurations/juniper/*.conf
!/configurations/juniper/srx-a.conf
!/configurations/juniper/srx-b.conf
/ansible/inventory.ini
/ansible/inventory/
/ansible/inventories/
/ansible/group_vars/
/ansible/host_vars/
/ansible/.ansible/
*.retry

# VM images, raw lab exports, and packet captures
*.qcow2
*.vmdk
*.vdi
*.vhd
*.vhdx
*.iso
*.img
*.ova
*.ovf
*.vmem
*.vmsn
*.vmx
*.unl
*.pcap
*.pcapng
*.cap

# Local tooling and editor state
.venv/
__pycache__/
.DS_Store
Thumbs.db
*.swp
LAB_STARTER_FILE_02

write_file ansible/inventory.example.ini <<'LAB_STARTER_FILE_03'
# TODO: Create an ignored local inventory with a group for the SRX devices.
# TODO: Add SRX-A and SRX-B with their controller-reachable management endpoints.
# TODO: Select the Junos network platform and NETCONF connection settings.
# TODO: Document any separate probe hosts and how they are reached.
# TODO: Load credentials from a private source and verify device host identities.
LAB_STARTER_FILE_03

write_file ansible/playbooks/backup.yml <<'LAB_STARTER_FILE_04'
# TODO: Define a play scoped to the two SRX devices.
# TODO: Establish NETCONF access and confirm each device's identity.
# TODO: Choose a collection operation to retrieve committed configuration.
# TODO: Store each result privately with device and run identifiers.
# TODO: Handle failed or incomplete backups and define repeated-run behavior.
# TODO: Record sanitized success or failure metadata for verification.
LAB_STARTER_FILE_04

write_file ansible/playbooks/validate.yml <<'LAB_STARTER_FILE_05'
# TODO: Define which hosts provide management state and which hosts originate traffic probes.
# TODO: Collect BGP peer state and the active IPv4 routes via NETCONF.
# TODO: Assert expected peer address, AS, session state, and allowed remote prefix.
# TODO: Verify expected forwarding using explicitly sourced site-to-site probes.
# TODO: Report an actionable failure and record sanitized output for both sites.
# TODO: Confirm the validation workflow preserves device configuration across runs.
LAB_STARTER_FILE_05

write_file ansible/README.md <<'LAB_STARTER_FILE_06'
# Ansible worksheets

Use these files during [Milestone 07](../milestones/07-ansible-automation/README.md).

| Starter file | Implementation task |
| --- | --- |
| [inventory.example.ini](inventory.example.ini) | Define controller-reachable management endpoints and required connection variables in a private inventory |
| [playbooks/backup.yml](playbooks/backup.yml) | Collect both Junos configurations and write recoverable, private backup files |
| [playbooks/validate.yml](playbooks/validate.yml) | Collect BGP and route state and assert expected sourced reachability |

Create a local inventory such as `ansible/inventory.ini` and store secrets separately. Decide which collection, dependencies, and Ansible core versions you need for your lab, then record them in the [environment plan](../docs/environment-plan.md). Save raw outputs under an ignored `private/`, `artifacts/`, or `backups/` directory and publish sanitized results in [Ansible evidence](../evidence/ansible/README.md).
LAB_STARTER_FILE_06

write_file configurations/juniper/srx-a.conf <<'LAB_STARTER_FILE_07'
# Comment-only worksheet for SRX-A.
# TODO: Record Junos version, lab revision, and the EVE-to-Junos interface map.
# TODO: Select the WAN interface and an endpoint in 198.51.100.0/30.
# TODO: Select the Site A LAN gateway in 10.10.10.0/24.
# TODO: Assign LAN, WAN, and future tunnel zones and determine allowed host-inbound traffic.
# TODO: Define and verify intended inter-zone allow and deny behavior.
# TODO: Design IKEv2 and route-based IPsec parameters and select the tunnel interface.
# TODO: Verify the proposed 169.254.100.0/30 tunnel addressing against the selected Junos release.
# TODO: Establish the temporary static-routing baseline and plan how to retire those routes.
# TODO: Define local AS 65001 and identify the tunnel neighbor in remote AS 65002.
# TODO: Design prefix policies for advertising 10.10.10.0/24 and accepting Site B's LAN.
# TODO: Migrate the Site A LAN to VLAN 10 during Milestone 06.
# TODO: Verify intended NETCONF management access during Milestone 07.
# TODO: Record validation results and the rollback procedure in the milestone notes.
LAB_STARTER_FILE_07

write_file configurations/juniper/srx-b.conf <<'LAB_STARTER_FILE_08'
# Comment-only worksheet for SRX-B.
# TODO: Record Junos version, lab revision, and the EVE-to-Junos interface map.
# TODO: Select the WAN interface and the other endpoint in 198.51.100.0/30.
# TODO: Select the Site B LAN gateway in 10.20.20.0/24.
# TODO: Assign LAN, WAN, and future tunnel zones and determine allowed host-inbound traffic.
# TODO: Define and verify intended inter-zone allow and deny behavior.
# TODO: Design IKEv2 and route-based IPsec parameters and select the tunnel interface.
# TODO: Verify the proposed 169.254.100.0/30 tunnel addressing against the selected Junos release.
# TODO: Establish the temporary static-routing baseline and plan how to retire those routes.
# TODO: Define local AS 65002 and identify the tunnel neighbor in remote AS 65001.
# TODO: Design prefix policies for advertising 10.20.20.0/24 and accepting Site A's LAN.
# TODO: Migrate the Site B LAN to VLAN 20 during Milestone 06.
# TODO: Verify intended NETCONF management access during Milestone 07.
# TODO: Record validation results and the rollback procedure in the milestone notes.
LAB_STARTER_FILE_08

write_file configurations/linux/ubuntu-a.md <<'LAB_STARTER_FILE_09'
# Ubuntu A worksheet

- TODO Record Ubuntu version, EVE NIC label, and Linux link name.
- TODO Select a host address and prefix in the Site A LAN, `10.10.10.0/24`.
- TODO Record the SRX-A LAN address chosen as the default gateway.
- TODO Apply the untagged baseline manually and decide how to persist it.
- TODO Move the LAN address and route to the VLAN 10 subinterface in Milestone 06.
- TODO Record interface, route, ARP, local gateway, and remote connectivity evidence.
- TODO Record how to roll back the VLAN migration using console access.
LAB_STARTER_FILE_09

write_file configurations/linux/ubuntu-b.md <<'LAB_STARTER_FILE_10'
# Ubuntu B worksheet

- TODO Record Ubuntu version, EVE NIC label, and Linux link name.
- TODO Select a host address and prefix in the Site B LAN, `10.20.20.0/24`.
- TODO Record the SRX-B LAN address chosen as the default gateway.
- TODO Apply the untagged baseline manually and decide how to persist it.
- TODO Move the LAN address and route to the VLAN 20 subinterface in Milestone 06.
- TODO Record interface, route, ARP, local gateway, and remote connectivity evidence.
- TODO Record how to roll back the VLAN migration using console access.
LAB_STARTER_FILE_10

write_file configurations/README.md <<'LAB_STARTER_FILE_11'
# Configuration worksheets

| Device | Worksheet |
| --- | --- |
| SRX-A | [srx-a.conf](juniper/srx-a.conf) |
| SRX-B | [srx-b.conf](juniper/srx-b.conf) |
| Ubuntu A | [ubuntu-a.md](linux/ubuntu-a.md) |
| Ubuntu B | [ubuntu-b.md](linux/ubuntu-b.md) |

Use these comments as a checklist while implementing directly on the lab devices. Keep working configurations, backups, and secrets under `private/` or outside the repository. The tracked Junos files are starter worksheets. Publish reviewed samples separately, for example under `configurations/juniper/examples/`.
LAB_STARTER_FILE_11

write_file docs/addressing-plan.md <<'LAB_STARTER_FILE_12'
# Addressing worksheet

Assign usable host addresses and map them to actual interfaces before configuring each phase. Keep the WAN network inside the isolated lab. `198.51.100.0/30` lies within TEST-NET-2. [RFC 5737](https://www.rfc-editor.org/info/rfc5737/)

The requested tunnel subnet `169.254.100.0/30` falls inside the IPv4 link-local block. RFC 3927 discourages manual assignment within this block and limits forwarding of link-local traffic. Check whether the selected Junos release can use the addresses as on-link tunnel endpoints for local BGP peering. Keep the prefix off LAN advertisements. If the release or lab design cannot support that use, record the finding and choose an unused RFC 1918 point-to-point subnet. [RFC 3927](https://www.rfc-editor.org/info/rfc3927/)

| Role | Device | Segment | Address with prefix | Interface or VLAN unit | Zone / gateway |
| --- | --- | --- | --- | --- | --- |
| Site A server | Ubuntu A | `10.10.10.0/24` | TODO | TODO | TODO local gateway |
| Site A gateway | SRX-A | `10.10.10.0/24` | TODO | TODO VLAN 10 in final design | TODO LAN zone |
| Site B server | Ubuntu B | `10.20.20.0/24` | TODO | TODO | TODO local gateway |
| Site B gateway | SRX-B | `10.20.20.0/24` | TODO | TODO VLAN 20 in final design | TODO LAN zone |
| WAN endpoint | SRX-A | `198.51.100.0/30` | TODO | TODO | TODO WAN zone |
| WAN endpoint | SRX-B | `198.51.100.0/30` | TODO | TODO | TODO WAN zone |
| Tunnel endpoint | SRX-A | `169.254.100.0/30` proposed | TODO | TODO | TODO tunnel zone |
| Tunnel endpoint | SRX-B | `169.254.100.0/30` proposed | TODO | TODO | TODO tunnel zone |
| Management | SRX-A, SRX-B, controller | TODO | TODO per endpoint | TODO | TODO |

## Planning checks

- [ ] Confirm the network, usable addresses, and broadcast address for each prefix.
- [ ] Confirm the two hosts use their respective local SRX LAN addresses as gateways.
- [ ] Record the physical-to-logical port mapping in the [cabling sheet](../topology/link-map.md).
- [ ] Record the BGP peer address for each SRX and confirm it resolves through the tunnel.
- [ ] Record the final address plan after the VLAN migration and any tunnel-prefix change.
LAB_STARTER_FILE_12

write_file docs/architecture-template.md <<'LAB_STARTER_FILE_13'
# As-built architecture worksheet

Complete this worksheet as decisions are implemented and verified. Start from the [target topology](../topology/README.md) and [addressing worksheet](addressing-plan.md).

| Design area | Decision and rationale | Validation or evidence |
| --- | --- | --- |
| EVE node sizing and image compatibility | TODO | TODO |
| Interface, VLAN, and addressing assignments | TODO | TODO |
| Management access and allowed control-plane services | TODO | TODO |
| WAN underlay and trust boundary | TODO | TODO |
| Tunnel interface, IKEv2 authentication method, and IPsec parameters | TODO | TODO |
| Static routing baseline and transition to BGP | TODO | TODO |
| eBGP neighbor reachability and prefix policy | TODO | TODO |
| Inter-zone forwarding and intended denials | TODO | TODO |
| Ansible controller, transports, and backup handling | TODO | TODO |

## Traffic flow

- Site A to Site B, including the return path. TODO
- Traffic terminating on an SRX, including the intended ingress interfaces. TODO
- SRX-to-SRX WAN transit and encapsulation. TODO
- Controller-to-SRX management path. TODO
- Deliberate policy denial and where it is observed. TODO

## Final diagram and limitations

- As-built diagram and revision. TODO
- Differences from the target plan and why they were necessary. TODO
- Simulated conditions, constraints, and deferred extensions. TODO
- Lab milestone and test run references. TODO
LAB_STARTER_FILE_13

write_file docs/change-record-template.md <<'LAB_STARTER_FILE_14'
# Lab change record

| Field | Entry |
| --- | --- |
| Date, milestone, and topology revision | TODO |
| Change objective and affected nodes | TODO |
| Prior state and recovery access | TODO |
| Expected traffic and control-plane behavior | TODO |
| Rollback trigger and procedure | TODO |
| Post-change checks and evidence | TODO |
| Outcome and follow-up | TODO |

## Change notes

TODO Record the sequence you followed, the observed behavior, and what changed from your initial plan.
LAB_STARTER_FILE_14

write_file docs/environment-plan.md <<'LAB_STARTER_FILE_15'
# Environment plan

## Memory budget for a 24 GB host

Use one EVE-NG VM in VMware Workstation and four guests within EVE-NG. Build the LANs and WAN with virtual Layer 2 networks. Verify that VMware exposes hardware virtualization to EVE-NG and that the selected vSRX image matches the EVE-NG template. [EVE-NG virtualization requirements](https://www.eve-ng.net/index.php/supported-hardware-and-software-systems/) · [Supported images](https://www.eve-ng.net/index.php/documentation/supported-images/)

| Component | Initial planning allocation | Measured use |
| --- | --- | --- |
| Windows host and VMware overhead | Reserve roughly 8–10 GB outside the EVE-NG allocation | TODO |
| EVE-NG VM | Plan 14–16 GB total, including all four nested guests | TODO |
| SRX-A and SRX-B | Budget 4 GB each if the selected KVM image and profile support it | TODO |
| Ubuntu A and Ubuntu B | Try 1.5–2 GB each for a minimal preinstalled image if the chosen image meets that budget | TODO |
| EVE-NG services and nested virtualization overhead | Leave the remaining 2–5 GB within the EVE-NG allocation | TODO |

These are planning allocations. Use the requirements of the exact image and installation method, then check memory pressure with all four nodes running and again during captures or automation. Test one vSRX first, then one Ubuntu guest, and add the remaining site after the first pair boots consistently. If installation needs more memory, install one Ubuntu guest at a time before measuring its steady-state needs. [Juniper vSRX KVM requirements](https://www.juniper.net/documentation/us/en/software/vsrx/vsrx-consolidated-deployment-guide/vsrx-kvm/topics/concept/security-vsrx-system-requirement-with-kvm.html)

Reuse WSL, an existing Linux host, or an Ubuntu lab node for the Ansible controller if it has a dedicated management path to both SRXs. Record which path remains reachable during a data-plane outage. Defer the ISP router until the base topology is validated and resource headroom is measured.

## Build inventory

| Item | Version or template | Authorized source or reference | Verification notes |
| --- | --- | --- | --- |
| VMware Workstation | TODO | TODO | TODO |
| EVE-NG Community Edition | TODO | TODO | TODO |
| vSRX / Junos | TODO | TODO | TODO |
| Ubuntu Server image | TODO | TODO | TODO |
| Ansible core and collection | TODO | TODO | TODO |

- [ ] Record virtual CPU allocations and image storage requirements.
- [ ] Record boot time, idle memory, and memory under test.
- [ ] Record EVE console and management network reachability.
- [ ] Record the private storage location for images and learner-owned backups.
LAB_STARTER_FILE_15

write_file docs/git-workflow.md <<'LAB_STARTER_FILE_16'
# Git and GitHub workflow

## Initialize the local repository

Open Git Bash or another shell in the scaffold root. Fill in the year and copyright holder in [LICENSE](../LICENSE) after confirming ownership of the material you plan to publish. Keep raw exports, credentials, backups, and unpublished screenshots in a private directory. Review the [evidence publishing checklist](../evidence/README.md) before staging.

```bash
git init -b main
git status --short --ignored
git add -- .gitattributes .gitignore LICENSE README.md bootstrap.sh docs topology configurations ansible scripts tests troubleshooting evidence learning-notes milestones
git diff --cached --stat
git diff --cached
git commit -m "chore: scaffold multi-site network infrastructure lab"
```

Set your Git author name and email if Git prompts for them. Use `git diff --cached` before every commit to catch secrets, output containing identifiers, or material you lack permission to redistribute.

## Push to GitHub

Create an empty GitHub repository named `multi-site-network-infrastructure-lab`. Select the intended visibility and leave GitHub's README, license, and ignore-file initialization options unchecked. Authenticate with your chosen GitHub method first. Replace `YOUR-ACCOUNT` with your account or organization name before running these commands. [GitHub guide to importing local code](https://docs.github.com/en/migrations/importing-source-code/using-the-command-line-to-import-source-code/adding-locally-hosted-code-to-github)

```bash
git remote add origin https://github.com/YOUR-ACCOUNT/multi-site-network-infrastructure-lab.git
git remote -v
git push -u origin main
```

Open the remote README and spot-check the diagram, relative links, and initial progress states.

## Suggested commit strategy

Use one commit for a coherent design, implementation, or evidence update. Keep milestone work on a short-lived branch if you want a review point before updating `main`. Link the evidence and update milestone progress once the corresponding checks pass.

| Stage | Example commit message |
| --- | --- |
| Scaffold | `chore: scaffold multi-site network infrastructure lab` |
| First build | `docs: record EVE-NG node sizing and interface mappings` |
| Feature verified | `docs: record IPsec tunnel establishment and forwarding checks` |
| Fault isolated | `docs: document VLAN mismatch and recovery evidence` |
| Automation verified | `test: add reviewed BGP validation and rerun evidence` |
| Portfolio review | `docs: publish as-built architecture and lab limitations` |

For ongoing work, use `git add -- <reviewed-paths>` with your actual file paths. If a credential is ever committed, revoke or rotate it and follow GitHub's removal procedure. [GitHub guide to removing sensitive data](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository)
LAB_STARTER_FILE_16

write_file docs/README.md <<'LAB_STARTER_FILE_17'
# Design and project documentation

| Document | When to use it |
| --- | --- |
| [Environment plan](environment-plan.md) | Before selecting images or allocating memory |
| [Architecture template](architecture-template.md) | To record design choices and update them after implementation |
| [Addressing worksheet](addressing-plan.md) | Before assigning interfaces, addresses, and gateways |
| [Change record](change-record-template.md) | Before a change that requires a rollback and retest plan |
| [Git and GitHub workflow](git-workflow.md) | During the initial scaffold commit and each milestone |
| [Repository tree](repository-tree.md) | To find starter files and their locations |
LAB_STARTER_FILE_17

write_file docs/repository-tree.md <<'LAB_STARTER_FILE_18'
# Repository tree

Starter files created by [bootstrap.sh](../bootstrap.sh).

```text
multi-site-network-infrastructure-lab/
├── .gitattributes
├── .gitignore
├── bootstrap.sh
├── LICENSE
├── README.md
├── ansible/
│   ├── inventory.example.ini
│   ├── README.md
│   └── playbooks/
│       ├── backup.yml
│       └── validate.yml
├── configurations/
│   ├── README.md
│   ├── juniper/
│   │   ├── srx-a.conf
│   │   └── srx-b.conf
│   └── linux/
│       ├── ubuntu-a.md
│       └── ubuntu-b.md
├── docs/
│   ├── addressing-plan.md
│   ├── architecture-template.md
│   ├── change-record-template.md
│   ├── environment-plan.md
│   ├── git-workflow.md
│   ├── README.md
│   └── repository-tree.md
├── evidence/
│   ├── README.md
│   ├── ansible/
│   │   └── README.md
│   ├── bgp/
│   │   └── README.md
│   ├── ipsec/
│   │   └── README.md
│   ├── linux/
│   │   └── README.md
│   ├── topology/
│   │   └── README.md
│   ├── troubleshooting/
│   │   └── README.md
│   └── vlan/
│       └── README.md
├── learning-notes/
│   ├── note-template.md
│   └── README.md
├── milestones/
│   ├── README.md
│   ├── 01-eve-ng-environment-setup/
│   │   └── README.md
│   ├── 02-linux-networking-fundamentals/
│   │   └── README.md
│   ├── 03-juniper-srx-and-junos/
│   │   └── README.md
│   ├── 04-ipsec-vpn/
│   │   └── README.md
│   ├── 05-routing-and-bgp/
│   │   └── README.md
│   ├── 06-vlan-and-network-segmentation/
│   │   └── README.md
│   ├── 07-ansible-automation/
│   │   └── README.md
│   ├── 08-troubleshooting-and-validation/
│   │   └── README.md
│   └── 09-portfolio-and-documentation/
│       └── README.md
├── scripts/
│   └── README.md
├── tests/
│   ├── README.md
│   ├── test-run-template.md
│   └── validation-checklist.md
├── topology/
│   ├── link-map.md
│   └── README.md
└── troubleshooting/
    ├── ansible-connectivity-failure.md
    ├── bgp-neighbor-failure.md
    ├── incident-template.md
    ├── ipsec-tunnel-failure.md
    ├── juniper-security-policy-issue.md
    ├── linux-routing-issue.md
    ├── README.md
    └── vlan-mismatch.md
```
LAB_STARTER_FILE_18

write_file evidence/ansible/README.md <<'LAB_STARTER_FILE_19'
# Ansible execution evidence

- Record the controller, Ansible and collection versions, targeted devices, run time, and sanitized play recap.
- Keep backup payloads private. Record the relevant artifact identifiers or checksums and whether both device backups succeeded.
- Capture assertion results, repeat-run behavior, and the expected failure and recovery from a controlled fault.

Use the [evidence publishing checklist](../README.md) before adding files here.
LAB_STARTER_FILE_19

write_file evidence/bgp/README.md <<'LAB_STARTER_FILE_20'
# BGP verification evidence

- Capture peer summaries from both SRXs with the intended tunnel addresses, AS numbers, and session state.
- Record advertised and received prefixes and the active remote-LAN route showing its protocol and next hop.
- Attach withdrawal and recovery observations, including the corresponding forwarding result.

Use the [evidence publishing checklist](../README.md) before adding files here.
LAB_STARTER_FILE_20

write_file evidence/ipsec/README.md <<'LAB_STARTER_FILE_21'
# IPsec evidence

- Collect sanitized IKEv2 and IPsec SA summaries from both gateways for the same run.
- Record the test traffic, the before/after counters, and the observed direction.
- Record a WAN capture summary showing encapsulation with the observation point and filter. Keep raw captures in private storage.

Use the [evidence publishing checklist](../README.md) before adding files here.
LAB_STARTER_FILE_21

write_file evidence/linux/README.md <<'LAB_STARTER_FILE_22'
# Linux connectivity evidence

- Record source host, interface, IP address and prefix, selected route, next hop, and neighbor state.
- Preserve local gateway and remote host tests in both directions once those paths are built.
- Summarize any traceroute or packet capture using the source, destination, time, and capture interface.

Use the [evidence publishing checklist](../README.md) before adding files here.
LAB_STARTER_FILE_22

write_file evidence/README.md <<'LAB_STARTER_FILE_23'
# Evidence library

Add evidence after collecting it in an actual EVE-NG run. Record the test or incident ID, timestamp, device and vantage point, commands or traffic source, and topology revision. For screenshots, include a caption that identifies what they show.

| Folder | Evidence |
| --- | --- |
| [topology/](topology/README.md) | EVE-NG topology and interface mapping |
| [bgp/](bgp/README.md) | Peer state, route exchange, and route withdrawal |
| [ipsec/](ipsec/README.md) | IKE and IPsec SAs, counters, and WAN observations |
| [linux/](linux/README.md) | Linux addressing, ARP, routing, and host reachability |
| [vlan/](vlan/README.md) | Interface tagging and post-migration tests |
| [ansible/](ansible/README.md) | Play results and backup metadata |
| [troubleshooting/](troubleshooting/README.md) | Before-state, diagnostic, and after-fix observations |

## Publishing checklist

- [ ] Tie each artifact to an observed lab result. Keep planned outcomes in the [validation checklist](../tests/validation-checklist.md).
- [ ] Identify each artifact as simulated lab evidence. Retain redaction markers where an excerpt has been sanitized.
- [ ] Remove credentials, PSKs, tokens, private keys, serial numbers, real IPs or hostnames, and personal data. Review screenshot backgrounds and visible terminal history.
- [ ] Keep raw backups, packet captures, images, and sensitive exports under `private/` or outside Git. Review each published file and the staged diff before committing.
- [ ] Link the artifact from the related milestone, test run, or incident report.
LAB_STARTER_FILE_23

write_file evidence/topology/README.md <<'LAB_STARTER_FILE_24'
# EVE-NG topology evidence

- Capture the four-node EVE-NG canvas with node names, WAN transit, and both LANs visible.
- Capture the initial and final layouts if they differ. Identify the topology revision in each caption.
- Link guest interface mappings and any resource observations to the environment and link worksheets.

Use the [evidence publishing checklist](../README.md) before adding files here.
LAB_STARTER_FILE_24

write_file evidence/troubleshooting/README.md <<'LAB_STARTER_FILE_25'
# Troubleshooting case evidence

- Group artifacts by incident ID and link them from the corresponding incident report.
- Record the before state, fault symptom, diagnostic observations, and after-fix result with timestamps and device roles.
- Include evidence that supports the root cause and regression check. Document remaining ambiguity in the case report.

Use the [evidence publishing checklist](../README.md) before adding files here.
LAB_STARTER_FILE_25

write_file evidence/vlan/README.md <<'LAB_STARTER_FILE_26'
# VLAN verification evidence

- Capture the Linux and Junos logical interface summaries for VLAN 10 and VLAN 20.
- Show tag observations from an identified capture point and record how the observation was made.
- Record gateway and remote LAN verification after migration and after restoring the deliberate mismatch.

Use the [evidence publishing checklist](../README.md) before adding files here.
LAB_STARTER_FILE_26

write_file learning-notes/note-template.md <<'LAB_STARTER_FILE_27'
# Learning note · TODO topic

- Date and milestone. TODO
- Concept in your own words. TODO
- Prediction and reason. TODO
- Experiment and observation. TODO
- What changed in your understanding. TODO
- References and evidence links. TODO
- Question to revisit. TODO
LAB_STARTER_FILE_27

write_file learning-notes/README.md <<'LAB_STARTER_FILE_28'
# Learning notes

Copy the [learning note template](note-template.md) for each experiment or design decision. Record your prediction before changing the lab, then describe what you observed and how it changed your understanding. Link observations to a milestone, test run, or incident.
LAB_STARTER_FILE_28

write_file LICENSE <<'LAB_STARTER_FILE_29'
MIT License

Copyright (c) [year] [copyright holder]

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
LAB_STARTER_FILE_29

write_file milestones/01-eve-ng-environment-setup/README.md <<'LAB_STARTER_FILE_30'
# Milestone 01 · EVE-NG Environment Setup

## Learning objectives

Build a resource-conscious lab and trace how EVE-NG connects virtual NICs to guest interfaces.

## Prerequisite knowledge

Basic VMware VM management, BIOS virtualization settings, console access, and distinctions between a VM image and a running VM.

## Architecture context

One EVE-NG Community Edition VM contains SRX-A, SRX-B, Ubuntu A, and Ubuntu B. The WAN is an isolated Layer 2 network. Use the [environment plan](../../docs/environment-plan.md) and [topology](../../topology/README.md).

## Key networking concepts

Nested virtualization, virtual NIC ordering, Layer 2 broadcast domains, console access, and separation between lab transit and management.

## Manual implementation tasks

1. Check available host RAM, disk capacity, and hardware virtualization. Install and prepare EVE-NG in VMware Workstation.
2. Obtain vSRX and Ubuntu images through authorized sources. Record image versions and follow the import procedure for each selected EVE template.
3. Boot one vSRX and one Ubuntu node. Confirm interactive console access before adding the second pair.
4. Create the two LAN links and the Layer 2 WAN transit. Map each EVE port to its guest interface using the [link map](../../topology/link-map.md).
5. Boot all four nodes and measure host and EVE-NG memory pressure.

## Questions before configuring

- Which virtualization layer runs each VM, and where does it get its memory?
- Which interfaces share each broadcast domain?
- How will you identify a WAN NIC on both the canvas and the Junos console?
- How will you recover console access if management connectivity breaks?

## Expected behavior

All four nodes reach their consoles, and the cabling map identifies each guest interface connected to a lab segment. The WAN is isolated from host and external networks.

## Verification checklist

- [ ] EVE-NG interface and console access work.
- [ ] Both image types boot on the selected templates.
- [ ] Both LANs and the WAN appear on the canvas and match the link map.
- [ ] All four nodes can run concurrently within the measured resource budget.

## Common troubleshooting scenarios

- A node fails to start. Check virtualization availability, template compatibility, image format, and free resources.
- A node is running but the console is blank. Compare console settings and check early boot state.
- An interface label disagrees with the canvas. Correlate link state or MAC addresses with one known attachment at a time.

## Evidence to capture

Record software versions, measured memory with all four nodes running, the initial [topology screenshot](../../evidence/topology/README.md), and the completed link map.

## Completion criteria

- [ ] Four nodes boot, console access works, the WAN layout is isolated, and the resource and interface records are linked.
LAB_STARTER_FILE_30

write_file milestones/02-linux-networking-fundamentals/README.md <<'LAB_STARTER_FILE_31'
# Milestone 02 · Linux Networking Fundamentals

## Learning objectives

Assign Linux IPv4 addresses manually and explain how subnet masks, ARP, routes, and forwarding affect a packet's path.

## Prerequisite knowledge

Milestone 01, basic shell navigation and privileges, IPv4 CIDR notation, and access to both Ubuntu consoles.

## Architecture context

Ubuntu A and Ubuntu B occupy separate site LANs. Configure their baseline interfaces untagged. Reserve the SRX gateway addresses now and retest those gateways after Milestone 03.

## Key networking concepts

On-link destination selection, ARP and neighbor state, default gateways, longest-prefix match, IP forwarding, ICMP, and interface-specific packet capture.

## Manual implementation tasks

1. Calculate each LAN's usable range and reserve the local gateway and endpoint addresses in the [addressing worksheet](../../docs/addressing-plan.md).
2. Identify the Ubuntu LAN NICs. Assign the chosen addresses and gateways manually using `iproute2`, then decide which settings should persist.
3. Predict the selected interface and next hop for an on-link destination and for a destination in the remote LAN. Compare with actual route lookups.
4. Practice `ping`, `traceroute`, and `tcpdump` alongside neighbor and route table inspection. Record what each shows while a gateway is unavailable.
5. If you need a successful on-link exchange before the SRXs are configured, temporarily attach the two Ubuntu endpoints to an isolated test segment with unused addresses. Restore the intended cabling and addressing afterward.
6. Inspect the Linux forwarding state and document when forwarding would matter on a router in a different design.

## Questions before configuring

- Which destinations trigger ARP for the destination, and which trigger ARP for a gateway?
- How can the kernel select a route while delivery still fails?
- Which indicators distinguish failed neighbor resolution from an ICMP reply being filtered?
- Which of your manual settings survive a reboot?

## Expected behavior

Each Ubuntu server has the intended address, link state, and route entries. End-to-end site connectivity is deferred until the SRX and overlay tasks. An unavailable gateway can produce unresolved neighbor state even when a default route is present.

## Verification checklist

- [ ] Interface names and address prefixes match the worksheets on both hosts.
- [ ] Route lookups select the expected interface and next hop.
- [ ] Neighbor state or capture evidence explains the on-link test outcome.
- [ ] The original site links and addresses are restored after any temporary exercise.

## Common troubleshooting scenarios

- The link is up with the wrong prefix. Compare route lookups for local and remote destinations.
- The default route points at an unreachable next hop. Compare the route with the neighbor table and attempted traffic.
- A packet capture appears empty. Verify the source, capture interface, filter, and traffic timing.

## Evidence to capture

Collect sanitized interface and route summaries, one neighbor observation, and a short capture summary with the actual `ping` or `traceroute` outcome. Use [Linux evidence](../../evidence/linux/README.md) and the [Ubuntu worksheets](../../configurations/README.md).

## Completion criteria

- [ ] Both Linux endpoints have verified baseline addressing and routing, and the local gateway checks are recorded for follow-up in Milestone 03.
LAB_STARTER_FILE_31

write_file milestones/03-juniper-srx-and-junos/README.md <<'LAB_STARTER_FILE_32'
# Milestone 03 · Juniper SRX and Junos

## Learning objectives

Navigate Junos, manage a reversible change, and verify interfaces, security zones, and policy intent.

## Prerequisite knowledge

Milestones 01–02, IPv4 and ARP basics, direct console access, and the planned SRX address assignments.

## Architecture context

Each vSRX is the gateway for its own untagged LAN and has one WAN link on the isolated Layer 2 segment. Define the zone design now and apply tunnel forwarding policy once the overlay exists.

## Key networking concepts

Operational and configuration modes, candidate and active configuration, commit and rollback, security zones, interface membership, traffic destined for the SRX, and transit policy evaluation.

## Manual implementation tasks

1. Inspect the live interface inventory in operational mode and correlate it with the link map.
2. Assign LAN and WAN interfaces and addresses on both SRXs using the address worksheet.
3. Choose LAN and WAN zones and the operational tests each interface may receive. Review the candidate before committing.
4. Plan inter-zone forwarding by source, destination, and service, including a deliberate denial to test after the tunnel exists.
5. Use console access to practice reviewing a candidate, checking a commit, and rolling back a small lab change. Restore the working baseline.
6. Retest Ubuntu-to-gateway and peer-WAN connectivity under the selected diagnostic access rules.

## Questions before configuring

- Which CLI mode shows live state, and which mode edits the candidate?
- How would you recover a change that interrupts management?
- How does the SRX evaluate a probe addressed to its own interface versus a packet it forwards?
- Which interfaces belong in each zone, and which diagnostic services are justified there?

## Expected behavior

Connected interfaces and ARP resolve on their respective segments. Authorized probes to each local gateway and to the peer WAN address succeed. The SRXs have a documented policy intent for traffic over the future overlay.

## Verification checklist

- [ ] Both LAN and WAN interfaces are up and use the intended addresses and zones.
- [ ] Each Ubuntu host verifies the local gateway under the chosen diagnostic access rules.
- [ ] Both SRX WAN endpoints verify reachability across the isolated transit.
- [ ] A small change is rolled back and its recovery is verified.
- [ ] Intended inter-zone permit and deny tests are recorded for later execution.

## Common troubleshooting scenarios

- A ping fails despite a valid ARP entry. Check whether the destination is local to the SRX and whether the ingress zone permits that service.
- A candidate fails validation. Read the reported hierarchy and verify the selected interface supports the intended mode.
- WAN neighbors fail ARP. Check port mapping, link state, and prefix agreement.

## Evidence to capture

Preserve sanitized interface and zone summaries, local and WAN baseline results, and a [change record](../../docs/change-record-template.md) for the rollback exercise.

## Completion criteria

- [ ] Baseline Layer 3 reachability and a reversible Junos change are verified on the lab topology, with zone and service decisions documented.
LAB_STARTER_FILE_32

write_file milestones/04-ipsec-vpn/README.md <<'LAB_STARTER_FILE_33'
# Milestone 04 · IPsec VPN

## Learning objectives

Build an IKEv2 route-based VPN manually and explain the relationship between WAN reachability, IKE SAs, Child SAs, tunnel interfaces, and forwarding.

## Prerequisite knowledge

Milestone 03, repeatable WAN checks, basic authentication and encryption concepts, and console-based recovery.

## Architecture context

SRX-A and SRX-B are the VPN gateways. The Layer 2 WAN carries the outer packets. The routed tunnel provides the future BGP path. Review the link-local caveat in the [addressing worksheet](../../docs/addressing-plan.md) before using the proposed overlay subnet.

## Key networking concepts

IKEv2 peer identities and authentication, IKE and IPsec proposals, ESP, Child SAs, traffic selectors, tunnel binding, MTU, and encryption/decryption counters.

## Manual implementation tasks

1. Reverify WAN endpoint reachability. Decide how the gateways will authenticate and store any secrets privately.
2. Research release-supported IKE and IPsec parameters. Record your choices and rationale in the architecture worksheet.
3. Configure a route-based VPN on both gateways. Associate it with the chosen tunnel interfaces and zone assignments.
4. Verify negotiation and choose a permissible tunnel-sourced test. Confirm which packets traverse the tunnel with counters or a WAN observation.
5. Record expected transit policy and the inter-site static-route checks to be performed in Milestone 05.

## Questions before configuring

- Which address identifies each WAN peer, and which address identifies each tunnel endpoint?
- Which mismatches can prevent IKE negotiation, and which can prevent a Child SA after IKE succeeds?
- How will routing select the tunnel and how does the SRX policy authorize traffic through it?
- What would increasing counters in only one direction suggest?

## Expected behavior

An IKEv2 SA and corresponding IPsec Child SA are visible on both SRXs. A sourced test permitted by the tunnel design increments the expected counters. The WAN carries observable encapsulated traffic for that test.

## Verification checklist

- [ ] WAN underlay baseline still passes.
- [ ] Both peers report the expected IKEv2 relationship.
- [ ] Child SAs are established and associated with the intended tunnel.
- [ ] A test tied to the tunnel produces matching counter or capture evidence.
- [ ] The actual tunnel prefix and any deviation from the proposed subnet are recorded.

## Common troubleshooting scenarios

- No IKE SA appears. Check underlay reachability, peer identity, authentication, and IKE negotiation evidence.
- IKE is up but a Child SA is absent. Compare IPsec parameters and traffic selectors.
- SAs are established but counters stay idle. Inspect route selection, tunnel binding, and traffic source before changing proposals.

## Evidence to capture

Record sanitized IKE and IPsec SA summaries, peer and tunnel identifiers, counter changes for a known test, and a filtered WAN observation in [IPsec evidence](../../evidence/ipsec/README.md).

## Completion criteria

- [ ] Both gateways show working SAs and corresponding tunnel traffic evidence. The underlay and overlay tests can be repeated independently.
LAB_STARTER_FILE_33

write_file milestones/05-routing-and-bgp/README.md <<'LAB_STARTER_FILE_34'
# Milestone 05 · Routing and BGP

## Learning objectives

Verify a static routing baseline, then establish eBGP across the VPN and validate route-policy and forwarding behavior independently.

## Prerequisite knowledge

Milestone 04, IPv4 route lookup, next-hop reachability, Junos policy basics, and an understanding of BGP autonomous systems.

## Architecture context

SRX-A is AS `65001` and SRX-B is AS `65002`. Peer over the tunnel and exchange the two site LAN prefixes. The WAN underlay stays isolated from the LAN route exchange.

## Key networking concepts

Static routes, BGP neighbor state, local and remote AS, TCP reachability, route export and import policy, selected route, next-hop resolution, and route withdrawal.

## Manual implementation tasks

1. Write the predicted forward and return paths. Add temporary static remote-LAN routes over the VPN and verify permitted inter-site traffic both ways.
2. Document which source and destination traffic the SRX policies permit. Test a deliberate deny using a reachable destination and an observable policy decision.
3. Configure eBGP manually. Choose the tunnel neighbor and local address, confirm the appropriate control-plane access, and restrict advertisement and acceptance to intended LAN prefixes.
4. Inspect sent and received prefixes, installed routes, and their next hops. Remove, disable, or deprioritize the temporary static routes so they cannot mask the BGP forwarding test.
5. Repeat both-direction forwarding and check that the active remote-LAN routes come from BGP. Observe a controlled session withdrawal and verify recovery.

## Questions before configuring

- Which AS number is local on each SRX, and how is the neighbor identified?
- Why is an explicit export policy useful, and which prefixes should each site advertise and accept?
- What distinguishes an Established session from a usable remote-LAN route?
- What happens with an incorrect peer AS? What evidence separates that case from absent TCP reachability?
- Could a static route make a successful ping misleading during the BGP test?

## Expected behavior

The static baseline works first. Both BGP peers then reach Established and advertise their intended LAN prefix. Each remote LAN becomes reachable through a BGP-learned route over the tunnel. A controlled peer loss withdraws the corresponding route, and restoration returns the route and permitted forwarding.

## Verification checklist

- [ ] Static baseline worked in both directions and is recorded separately.
- [ ] Both peers report Established over the recorded tunnel addresses.
- [ ] Sent and accepted prefixes match the planned prefix policy.
- [ ] Active routes and next hops confirm BGP supplies the remote LAN paths.
- [ ] Permitted traffic succeeds and the deliberate policy deny is observable.
- [ ] Peer loss and recovery produce the expected route and forwarding changes.

## Common troubleshooting scenarios

- The neighbor stays Idle or Active. Check tunnel reachability, TCP access, and peer addressing.
- The session fails during negotiation. Review AS assignments and logs on both SRXs.
- The session establishes with no usable routes. Trace advertised, received, accepted, and active routes for one prefix.
- Routes are present but hosts fail to communicate. Inspect policy, return routing, and packet counters.

## Evidence to capture

Capture the static baseline, [BGP peer and route evidence](../../evidence/bgp/README.md), two-direction host tests, an observed deny, and a withdrawal/recovery timeline.

## Completion criteria

- [ ] Both peers exchange only intended LAN routes and forward over the VPN using BGP-learned paths, with baseline, withdrawal, and recovery evidence linked.
LAB_STARTER_FILE_34

write_file milestones/06-vlan-and-network-segmentation/README.md <<'LAB_STARTER_FILE_35'
# Milestone 06 · VLAN and Network Segmentation

## Learning objectives

Migrate the LANs to 802.1Q and distinguish link state, frame tagging, subnet addressing, and routed reachability.

## Prerequisite knowledge

Milestones 02–05, an operational baseline, Linux interface naming, Junos logical interfaces, and console recovery access.

## Architecture context

Site A uses VLAN 10 with `10.10.10.0/24`. Site B uses VLAN 20 with `10.20.20.0/24`. Tags are local to the corresponding Ubuntu-to-SRX LAN link. The VPN carries routed IP traffic between sites.

## Key networking concepts

802.1Q headers, tagged and untagged frames, VLAN subinterfaces, matching VLAN IDs, broadcast domains, parent interfaces, and capture offload effects.

## Manual implementation tasks

1. Record the untagged baseline and a rollback plan. Identify the Linux parent NIC and corresponding SRX port on each site.
2. Research the tagged interface model supported by the selected vSRX image and confirm the EVE LAN path can carry tagged frames.
3. Migrate one site at a time. Create the Linux VLAN subinterface and corresponding SRX tagged logical interface. Move the LAN addresses and zone binding to the chosen logical interfaces.
4. Verify local ARP and gateway reachability after each change. Then verify BGP state, route advertisements, and cross-site forwarding again.
5. Create a temporary tag mismatch on one isolated LAN, observe the symptom, restore both sides, and rerun the baseline checks.

## Questions before configuring

- Which interface transmits the tag and which interface consumes it?
- Where will the site IP address live after migration?
- How can a physical link stay up while the gateway is unreachable?
- Why can an EVE-side capture and a Linux guest capture show different tag visibility?

## Expected behavior

Both LANs pass traffic on their assigned tags. Each Ubuntu host reaches its gateway and the permitted remote LAN. A deliberate mismatch disrupts the affected LAN, and restoration recovers it.

## Verification checklist

- [ ] Linux and Junos agree on VLAN 10 at Site A and VLAN 20 at Site B.
- [ ] Evidence confirms tag behavior at a suitable observation point.
- [ ] Local gateways and bidirectional inter-site forwarding pass after both migrations.
- [ ] BGP and IPsec state match the expected post-change baseline.
- [ ] The mismatch and subsequent recovery are repeatable or documented with actual observations.

## Common troubleshooting scenarios

- The interface is up but ARP fails. Compare tag IDs, the physical link map, and where addresses are assigned.
- The old parent interface still owns the LAN address. Compare route selection and the Linux interface configuration.
- A capture omits the expected tag. Check the capture location, interface choice, and offload handling.

## Evidence to capture

Record tagged interface summaries, sanitized tag observations, local and remote reachability, and the mismatch case in [VLAN evidence](../../evidence/vlan/README.md).

## Completion criteria

- [ ] Both tagged LANs are verified, the as-built link map is updated, and forwarding passes again after the controlled mismatch.
LAB_STARTER_FILE_35

write_file milestones/07-ansible-automation/README.md <<'LAB_STARTER_FILE_36'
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
LAB_STARTER_FILE_36

write_file milestones/08-troubleshooting-and-validation/README.md <<'LAB_STARTER_FILE_37'
# Milestone 08 · Troubleshooting and Validation

## Learning objectives

Isolate network failures systematically and prove that a targeted resolution restores the affected behavior.

## Prerequisite knowledge

Milestones 01–07, a working baseline, console recovery, safe rollback, and the manual and automated validation plans.

## Architecture context

The completed lab provides independently observable layers across management, Linux endpoints, VLANs, SRX policy, WAN transit, the IPsec overlay, and BGP.

## Key networking concepts

Failure domains, control plane and data plane, known-good baseline, one-variable testing, falsifiable hypotheses, and regression verification.

## Manual implementation tasks

1. Record a pre-fault acceptance run and confirm recovery access.
2. Plan isolated lab exercises covering IPsec, BGP, VLAN, Linux routing, SRX policy, and Ansible connectivity using the [incident templates](../../troubleshooting/README.md).
3. Introduce one reversible fault per exercise. Record the symptom and timestamp before changing anything else.
4. Order hypotheses by the observations. Select a check that can distinguish the two most plausible causes and record its result.
5. Restore the affected setting, repeat the original test, and rerun relevant acceptance checks. Preserve any unresolved findings as open items.

## Questions before configuring

- What was working before the fault, and what should still work during it?
- Which test best narrows the affected layer without changing state?
- What observation would rule out each hypothesis?
- How will you prove the fix restored the expected path and policy behavior?

## Expected behavior

Each planned fault yields observed symptoms with a traceable diagnostic path. The restored lab reaches its earlier verified state, including expected denials and automated checks.

## Verification checklist

- [ ] A dated baseline exists before the exercises.
- [ ] Reports cover all six requested failure categories and cite actual evidence.
- [ ] Each report ties its root cause to an observation and records the commands used.
- [ ] Original failing tests pass after restoration where a resolution was reached.
- [ ] Final regression results and any open issues are recorded.

## Common troubleshooting scenarios

- Multiple symptoms appear after one fault. Find their shared dependency and check the earliest layer you can observe.
- CLI and automation disagree. Reconcile sources, timestamps, and management versus data-plane vantage points.
- A change clears a symptom temporarily. Repeat the original trigger and test whether the suspected cause still exists.

## Evidence to capture

Record case IDs, change and observation times, relevant command results, and before/after proof. Link the cases to the [acceptance matrix](../../tests/validation-checklist.md) and [troubleshooting evidence](../../evidence/troubleshooting/README.md).

## Completion criteria

- [ ] The six categories have evidence-backed reports. The final acceptance run is recorded and any unresolved deviations are explained.
LAB_STARTER_FILE_37

write_file milestones/09-portfolio-and-documentation/README.md <<'LAB_STARTER_FILE_38'
# Milestone 09 · Portfolio and Documentation

## Learning objectives

Publish a reviewable account of the lab that shows what you built, the tradeoffs you made, and how you verified and debugged it.

## Prerequisite knowledge

Milestones 01–08, a Git working tree, your as-built notes, and original evidence from actual lab runs.

## Architecture context

The portfolio documents a simulated two-site infrastructure. The as-built topology should match the versions, interfaces, prefixes, and traffic paths observed in the final run.

## Key networking concepts

As-built documentation, evidence traceability, configuration sanitization, attribution, versioned changes, and limits of simulation.

## Manual implementation tasks

1. Finalize the architecture diagram, link map, address plan, versions, and design rationale.
2. Update the root README with actual status and a clear path to the final tests and incident reports.
3. Prepare sanitized, learner-authored configuration examples. Verify permission and attribution for any third-party material you choose to reference.
4. Add actual verification results and screenshots. Keep expected outcomes labeled and link the corresponding observations.
5. Review the repository from the perspective of a technical recruiter or Upwork client. Verify that the examples, results, and simulation limits are clear.
6. Follow the [GitHub workflow](../../docs/git-workflow.md) to inspect staged material and publish with the intended visibility.

## Questions before configuring

- Which claims can a reviewer trace to specific artifacts or test IDs?
- Which design differences arose during implementation and why?
- Which identifiers or secrets could appear in a configuration, screenshot, capture, or Git history?
- Which aspects of a production environment were outside the simulation?

## Expected behavior

A reviewer can navigate from the README to the as-built topology, validation results, and troubleshooting evidence. Every claim about observed behavior comes from an actual lab run.

## Verification checklist

- [ ] The diagram and address worksheet match the verified final build.
- [ ] Relevant tests link to screenshots or sanitized observations.
- [ ] Samples and screenshots are reviewed for secrets, private identifiers, and redistribution rights.
- [ ] License fields and milestone trackers are current.
- [ ] GitHub renders the README, diagram, and relative links.
- [ ] The project describes simulated experience accurately.

## Common troubleshooting scenarios

- Diagram and test evidence disagree. Identify their revisions and document the actual build used.
- A screenshot lacks context. Add a caption with the node, source, date, and test ID.
- A sensitive value appears in staged files. Remove it, inspect the current diff and history, and follow the Git workflow if already committed.

## Evidence to capture

Publish the final topology screenshot, one dated acceptance run, supporting sanitized excerpts, and incident links. Summarize any lab limitations and remaining work.

## Completion criteria

- [ ] The repository is published at the intended visibility and a reviewer can verify the lab's scope, design, measured results, and troubleshooting claims from the linked artifacts.
LAB_STARTER_FILE_38

write_file milestones/README.md <<'LAB_STARTER_FILE_39'
# Learning milestones

Follow the [progress tracker](../README.md#milestone-progress) in order. Use the baseline from each milestone to verify that the next change preserves the behavior it depends on.

For each milestone, write down your predictions, make the changes yourself, and collect actual verification evidence. When requesting a review, share the milestone, relevant sanitized configuration or diagram, predicted behavior, observed behavior, and the checks you already ran. Review starts with concepts and diagnostic questions, then explains the specific behavior your evidence shows. Ask for a step-by-step solution after documenting an attempt if you need one.

Use the [learning note](../learning-notes/note-template.md) for questions and experiments and the [test run template](../tests/test-run-template.md) for observed results.
LAB_STARTER_FILE_39

write_file README.md <<'LAB_STARTER_FILE_40'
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
LAB_STARTER_FILE_40

write_file scripts/README.md <<'LAB_STARTER_FILE_41'
# Learner-written scripts

Use this directory for utilities you write after performing the equivalent tasks manually. Document the purpose, inputs, dependencies, and validation for each utility you add. The scaffold generator is [bootstrap.sh](../bootstrap.sh) at the repository root.
LAB_STARTER_FILE_41

write_file tests/README.md <<'LAB_STARTER_FILE_42'
# Manual lab validation

Use the [validation checklist](validation-checklist.md) for milestone gates and the final acceptance run. Copy the [test run record](test-run-template.md) before running checks and record actual outcomes alongside expectations. Add learner-written automated validation in [Milestone 07](../milestones/07-ansible-automation/README.md) after the manual checks are understood.
LAB_STARTER_FILE_42

write_file tests/test-run-template.md <<'LAB_STARTER_FILE_43'
# Validation run · TODO run ID

| Field | Entry |
| --- | --- |
| Date and time with timezone | TODO |
| Milestone and topology revision | TODO |
| Commit or change record | TODO |
| Versions and source vantage points | TODO |
| Baseline, post-change, or regression run | TODO |

| Check ID | Source, destination, and observed interface | Command or method | Expected | Actual | Result | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| TODO | TODO | TODO | TODO | TODO | TODO | TODO |

Use pass, fail, blocked, or deferred for each result. Record why a check was blocked or deferred.

## Follow-up

- Related incidents or changes. TODO
- Check IDs to rerun and conditions for rerun. TODO
- Deviations or known limits of the test. TODO
LAB_STARTER_FILE_43

write_file tests/validation-checklist.md <<'LAB_STARTER_FILE_44'
# Validation checklist

Record the baseline before each change. For every check, use the [test run template](test-run-template.md) to capture the source, actual result, and evidence. Keep failed or blocked checks visible until they are explained or rerun.

| Done | ID | Milestone | Check | Expected result |
| --- | --- | --- | --- | --- |
| ☐ | ENV-01 | 01 | EVE-NG host and four guest consoles | All nodes start, are accessible, match the link map, and fit the measured memory budget |
| ☐ | LNX-01 | 02 | Linux address, link, route, and ARP inspection on both hosts | Interfaces, prefix lengths, and selected next hops match the worksheet. Neighbor resolution agrees with the test setup |
| ☐ | SRX-01 | 03 | Each Ubuntu host probes its own gateway | Both permitted probes succeed on the intended LAN links |
| ☐ | SRX-02 | 03 | Both SRXs test WAN reachability with their WAN source | The peer WAN endpoint is reachable on the Layer 2 transit |
| ☐ | SRX-03 | 03 | Candidate review and rollback exercise | The known-good settings and reachability are restored |
| ☐ | VPN-01 | 04 | IKEv2 and IPsec SA inspection on both SRXs | The intended peers form an IKEv2 SA and corresponding IPsec Child SAs |
| ☐ | VPN-02 | 04 | Tunnel-sourced test and WAN observation | The permitted test uses the tunnel. Counters and WAN observation show the corresponding encapsulated traffic |
| ☐ | RTE-01 | 05 | Temporary static routes and permitted host traffic both ways | Both remote LANs are reachable through static routes over the VPN before BGP validation |
| ☐ | BGP-01 | 05 | Peer state and identity | Both peers reach Established using tunnel addresses and the intended AS numbers |
| ☐ | BGP-02 | 05 | Advertised, accepted, and installed prefixes | The intended LAN prefix is exchanged per site. Each active remote-LAN route is learned from BGP and uses the tunnel next hop |
| ☐ | BGP-03 | 05 | Sourced host-to-host probes from A to B and B to A | Permitted traffic succeeds after static routes have been removed or made non-preferred |
| ☐ | POL-01 | 05 | Send traffic matching the documented deny under a healthy route baseline | The intended policy denies the flow, with evidence that distinguishes a policy denial from a routing failure |
| ☐ | BGP-04 | 05 | Controlled peer loss and restoration | The remote BGP route is withdrawn and the expected path returns when peering recovers |
| ☐ | VLAN-01 | 06 | Site A and B tag observations | Corresponding LAN links use VLAN 10 and VLAN 20 after migration |
| ☐ | VLAN-02 | 06 | Local gateway, host-to-host, and policy regression after tagging | Permitted flows pass and the documented denial still occurs |
| ☐ | AUT-01 | 07 | NETCONF management checks | Both SRXs can be identified and queried from the controller |
| ☐ | AUT-02 | 07 | Backup play against both devices | The run produces two attributable backups in private storage |
| ☐ | AUT-03 | 07 | Repeat the backup and validation runs | Device configurations remain stable and local changes match the documented artifact policy |
| ☐ | AUT-04 | 07 | Evaluate a healthy run and a deliberate fault | Assertions pass on the baseline, fail with a useful result for the fault, and pass after restoration |
| ☐ | TRB-01 | 08 | Review the six troubleshooting cases and rerun applicable baseline checks | Diagnoses have evidence and the final state is verified. Any unresolved deviations are documented |
| ☐ | DOC-01 | 09 | Review the portfolio from its published landing page | Diagram, test evidence, and sanitized examples are navigable and accurately describe the simulated lab |

## Useful diagnostic starting points

- Linux link, addressing, neighbor, and route checks can start with `ip link`, `ip address`, `ip neigh`, and `ip route`. Decide what you should see before running a sourced probe or capture.
- On Junos, locate the operational views for interface state, ARP, route protocol and next hop, IKE and IPsec SAs, BGP summary and routes, and security policy or flow counters. Confirm the syntax for your release.
- For Ansible, record the inventory target and controller vantage point, then use sanitized recap and assertion output to separate management access from probe failures.

During final acceptance, rerun applicable checks on the tagged topology. Use the earlier dated runs for the untagged or static-only baseline and identify their revisions in the final record.
LAB_STARTER_FILE_44

write_file topology/link-map.md <<'LAB_STARTER_FILE_45'
# EVE-NG link map

Fill in labels from the EVE-NG canvas and verify interface names from the device consoles. Use an isolated management segment if required for Ansible and document the chosen attachment.

| Network or adjacency | Endpoints | EVE network / port labels | Guest interfaces | Frame or path expectations |
| --- | --- | --- | --- | --- |
| Site A LAN | Ubuntu A ↔ SRX-A | TODO | TODO | Untagged initially, VLAN 10 after migration |
| Site B LAN | Ubuntu B ↔ SRX-B | TODO | TODO | Untagged initially, VLAN 20 after migration |
| WAN transit | SRX-A ↔ SRX-B | TODO | TODO | Isolated Layer 2 network carrying WAN traffic |
| IPsec overlay | SRX-A ↔ SRX-B | Logical link | TODO tunnel units | Encapsulated over the WAN |
| Management | Controller ↔ SRX-A and SRX-B | TODO | TODO | Document controller reachability and management scope |

- EVE-NG lab name and revision. TODO
- Console access and recovery method for each node. TODO
- Evidence link for verified port mapping. TODO
LAB_STARTER_FILE_45

write_file topology/README.md <<'LAB_STARTER_FILE_46'
# Target topology

```mermaid
flowchart LR
    subgraph A["Site A · AS 65001"]
        UA["Ubuntu A"] ---|"10.10.10.0/24 · final VLAN 10"| SA["SRX-A"]
    end
    subgraph B["Site B · AS 65002"]
        SB["SRX-B"] ---|"10.20.20.0/24 · final VLAN 20"| UB["Ubuntu B"]
    end
    SA --- WAN["Isolated Layer 2 WAN · 198.51.100.0/30"] --- SB
    SA <-.->|"IKEv2/IPsec overlay · eBGP · proposed 169.254.100.0/30"| SB
```

The direct SRX-to-SRX overlay line represents a logical tunnel over the WAN network. Each Ubuntu node attaches to its own site LAN. Begin with untagged frames on both LAN links, then migrate each LAN to the assigned VLAN in Milestone 06. The Layer 2 transit comes from EVE-NG and adds no router VM. An ISP router can be evaluated later as a separate design exercise.

- [Link map](link-map.md) for recording actual EVE connections and guest interface names
- [Addressing worksheet](../docs/addressing-plan.md) for subnet and endpoint assignments
- [As-built architecture worksheet](../docs/architecture-template.md) for the design record
LAB_STARTER_FILE_46

write_file troubleshooting/ansible-connectivity-failure.md <<'LAB_STARTER_FILE_47'
# Ansible connectivity failure

- Case ID and date. TODO
- Milestone and topology revision. TODO
- Related baseline or test run. TODO

## Problem description

TODO Identify the controller, managed host, and point of failure.

## Expected behavior

TODO Record the expected management path, transport, and account access.

## Actual behavior

TODO Record symptoms, scope, and timestamps from the actual incident.

## Initial hypotheses

TODO Consider inventory targeting, management routing, host identity, NETCONF service, and client dependencies.

## Diagnostic commands used

| Node and vantage point | Command | Reason for running it | Observation or evidence link |
| --- | --- | --- | --- |
| TODO | TODO | TODO | TODO |

## Evidence collected

TODO Link sanitized before-state outputs and relevant evidence. Record capture points and timestamps.

## Root cause

TODO Explain the cause only after observations support it. Identify any unresolved uncertainty.

## Resolution

TODO Record the actual correction, its scope, and any rollback used.

## Verification after the fix

TODO Rerun the failed check and the relevant baseline checks. Link the observed results.

## Lessons learned

TODO Record what narrowed the fault and what you would check earlier next time.
LAB_STARTER_FILE_47

write_file troubleshooting/bgp-neighbor-failure.md <<'LAB_STARTER_FILE_48'
# BGP neighbor failure

- Case ID and date. TODO
- Milestone and topology revision. TODO
- Related baseline or test run. TODO

## Problem description

TODO Identify the affected SRX, peer address, and routing stage.

## Expected behavior

TODO Record the intended peer state and route behavior.

## Actual behavior

TODO Record symptoms, scope, and timestamps from the actual incident.

## Initial hypotheses

TODO Consider peer identity, AS values, tunnel reachability, TCP access, and recent policy changes.

## Diagnostic commands used

| Node and vantage point | Command | Reason for running it | Observation or evidence link |
| --- | --- | --- | --- |
| TODO | TODO | TODO | TODO |

## Evidence collected

TODO Link sanitized before-state outputs and relevant evidence. Record capture points and timestamps.

## Root cause

TODO Explain the cause only after observations support it. Identify any unresolved uncertainty.

## Resolution

TODO Record the actual correction, its scope, and any rollback used.

## Verification after the fix

TODO Rerun the failed check and the relevant baseline checks. Link the observed results.

## Lessons learned

TODO Record what narrowed the fault and what you would check earlier next time.
LAB_STARTER_FILE_48

write_file troubleshooting/incident-template.md <<'LAB_STARTER_FILE_49'
# Incident report · TODO title

- Case ID and date. TODO
- Milestone and topology revision. TODO
- Related baseline or test run. TODO

## Problem description

TODO Record the reports or observations that first identified the problem.

## Expected behavior

TODO Identify the affected test and the baseline it should match.

## Actual behavior

TODO Record symptoms, scope, and timestamps from the actual incident.

## Initial hypotheses

TODO List plausible causes and a check that would distinguish each one.

## Diagnostic commands used

| Node and vantage point | Command | Reason for running it | Observation or evidence link |
| --- | --- | --- | --- |
| TODO | TODO | TODO | TODO |

## Evidence collected

TODO Link sanitized before-state outputs and relevant evidence. Record capture points and timestamps.

## Root cause

TODO Explain the cause only after observations support it. Identify any unresolved uncertainty.

## Resolution

TODO Record the actual correction, its scope, and any rollback used.

## Verification after the fix

TODO Rerun the failed check and the relevant baseline checks. Link the observed results.

## Lessons learned

TODO Record what narrowed the fault and what you would check earlier next time.
LAB_STARTER_FILE_49

write_file troubleshooting/ipsec-tunnel-failure.md <<'LAB_STARTER_FILE_50'
# IPsec tunnel failure

- Case ID and date. TODO
- Milestone and topology revision. TODO
- Related baseline or test run. TODO

## Problem description

TODO Identify the gateway pair, tunnel, and affected traffic.

## Expected behavior

TODO Record expected WAN reachability, IKE and Child SA state, and counters.

## Actual behavior

TODO Record symptoms, scope, and timestamps from the actual incident.

## Initial hypotheses

TODO Consider underlay reachability, peer identity, proposals, selectors, and tunnel binding.

## Diagnostic commands used

| Node and vantage point | Command | Reason for running it | Observation or evidence link |
| --- | --- | --- | --- |
| TODO | TODO | TODO | TODO |

## Evidence collected

TODO Link sanitized before-state outputs and relevant evidence. Record capture points and timestamps.

## Root cause

TODO Explain the cause only after observations support it. Identify any unresolved uncertainty.

## Resolution

TODO Record the actual correction, its scope, and any rollback used.

## Verification after the fix

TODO Rerun the failed check and the relevant baseline checks. Link the observed results.

## Lessons learned

TODO Record what narrowed the fault and what you would check earlier next time.
LAB_STARTER_FILE_50

write_file troubleshooting/juniper-security-policy-issue.md <<'LAB_STARTER_FILE_51'
# Juniper security policy issue

- Case ID and date. TODO
- Milestone and topology revision. TODO
- Related baseline or test run. TODO

## Problem description

TODO Identify source, destination, service, ingress interface, and direction.

## Expected behavior

TODO Record the intended action and the applicable SRX zone or host-inbound rule.

## Actual behavior

TODO Record symptoms, scope, and timestamps from the actual incident.

## Initial hypotheses

TODO Consider the ingress and egress zone pair, rule ordering, source and destination match, and whether the packet terminates on the SRX.

## Diagnostic commands used

| Node and vantage point | Command | Reason for running it | Observation or evidence link |
| --- | --- | --- | --- |
| TODO | TODO | TODO | TODO |

## Evidence collected

TODO Link sanitized before-state outputs and relevant evidence. Record capture points and timestamps.

## Root cause

TODO Explain the cause only after observations support it. Identify any unresolved uncertainty.

## Resolution

TODO Record the actual correction, its scope, and any rollback used.

## Verification after the fix

TODO Rerun the failed check and the relevant baseline checks. Link the observed results.

## Lessons learned

TODO Record what narrowed the fault and what you would check earlier next time.
LAB_STARTER_FILE_51

write_file troubleshooting/linux-routing-issue.md <<'LAB_STARTER_FILE_52'
# Linux routing issue

- Case ID and date. TODO
- Milestone and topology revision. TODO
- Related baseline or test run. TODO

## Problem description

TODO Identify the Ubuntu host, source address, destination, and symptom.

## Expected behavior

TODO Record the intended interface, next hop, and return path.

## Actual behavior

TODO Record symptoms, scope, and timestamps from the actual incident.

## Initial hypotheses

TODO Consider prefix length, route preference, gateway reachability, and neighbor state.

## Diagnostic commands used

| Node and vantage point | Command | Reason for running it | Observation or evidence link |
| --- | --- | --- | --- |
| TODO | TODO | TODO | TODO |

## Evidence collected

TODO Link sanitized before-state outputs and relevant evidence. Record capture points and timestamps.

## Root cause

TODO Explain the cause only after observations support it. Identify any unresolved uncertainty.

## Resolution

TODO Record the actual correction, its scope, and any rollback used.

## Verification after the fix

TODO Rerun the failed check and the relevant baseline checks. Link the observed results.

## Lessons learned

TODO Record what narrowed the fault and what you would check earlier next time.
LAB_STARTER_FILE_52

write_file troubleshooting/README.md <<'LAB_STARTER_FILE_53'
# Troubleshooting journal

Copy a template into a dated case file when you encounter or deliberately reproduce a failure in the lab. Record the baseline before making the change, collect observations before fixing it, and give the restored state the same test that exposed the issue.

| Template | Use it for |
| --- | --- |
| [General incident](incident-template.md) | Any fault outside the categories below |
| [BGP neighbor failure](bgp-neighbor-failure.md) | Adjacency, route exchange, or active-route failures |
| [IPsec tunnel failure](ipsec-tunnel-failure.md) | IKE, Child SA, or tunnel forwarding failures |
| [VLAN mismatch](vlan-mismatch.md) | Tags, parent interfaces, and LAN frame delivery |
| [Linux routing issue](linux-routing-issue.md) | Address, gateway, route, or neighbor resolution issues |
| [Juniper security policy issue](juniper-security-policy-issue.md) | Unexpected forwarding or traffic destined for the SRX |
| [Ansible connectivity failure](ansible-connectivity-failure.md) | Controller reachability, authentication, or NETCONF issues |

Link published artifacts in [troubleshooting evidence](../evidence/troubleshooting/README.md) and reference the relevant [validation check](../tests/validation-checklist.md).
LAB_STARTER_FILE_53

write_file troubleshooting/vlan-mismatch.md <<'LAB_STARTER_FILE_54'
# VLAN mismatch

- Case ID and date. TODO
- Milestone and topology revision. TODO
- Related baseline or test run. TODO

## Problem description

TODO Identify the affected LAN link, peer ports, and migration stage.

## Expected behavior

TODO Record the intended frame tagging at each end and the expected gateway test.

## Actual behavior

TODO Record symptoms, scope, and timestamps from the actual incident.

## Initial hypotheses

TODO Consider unequal VLAN IDs, a tag boundary mismatch, and parent or logical interface placement.

## Diagnostic commands used

| Node and vantage point | Command | Reason for running it | Observation or evidence link |
| --- | --- | --- | --- |
| TODO | TODO | TODO | TODO |

## Evidence collected

TODO Link sanitized before-state outputs and relevant evidence. Record capture points and timestamps.

## Root cause

TODO Explain the cause only after observations support it. Identify any unresolved uncertainty.

## Resolution

TODO Record the actual correction, its scope, and any rollback used.

## Verification after the fix

TODO Rerun the failed check and the relevant baseline checks. Link the observed results.

## Lessons learned

TODO Record what narrowed the fault and what you would check earlier next time.
LAB_STARTER_FILE_54

# Copy this script so the generated scaffold can also be reproduced.
write_file bootstrap.sh < "$script_file"
printf 'Scaffold ready in %s\n' "$(pwd -P)"
