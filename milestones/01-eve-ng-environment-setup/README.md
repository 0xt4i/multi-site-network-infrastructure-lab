# Milestone 01 · EVE-NG Environment Setup

## Learning objectives

Build a resource-conscious lab and trace how EVE-NG connects virtual NICs to guest interfaces.

## Prerequisite knowledge

Basic VMware VM management, BIOS virtualization settings, console access, and distinctions between a VM image and a running VM.

## Architecture context

One EVE-NG VM contains SRX-A, SRX-B, Ubuntu A, and Ubuntu B. The WAN is an isolated Layer 2 network. Use the [environment plan](../../docs/environment-plan.md) and [topology](../../topology/README.md).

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

Record software versions, measured memory with all four nodes running, the initial [topology screenshot](../../evidence/topology/README.md), [EVE-NG setup evidence](../../evidence/environment/README.md), and the completed link map.

## Completion criteria

- [ ] Four nodes boot, console access works, the WAN layout is isolated, and the resource and interface records are linked.
