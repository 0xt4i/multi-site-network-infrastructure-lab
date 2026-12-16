# EVE-NG environment setup evidence

## vSRX image staging

- Image: `junos-vsrx3-x86-64-21.3R1.9.qcow2` (vSRX3, Junos 21.3R1.9).
- Transfer screenshot: [m01-vsrx-image-transfer.png](m01-vsrx-image-transfer.png). The displayed private host address is redacted.
- EVE-NG directory screenshot: [m01-vsrx-image-staging-directory.png](m01-vsrx-image-staging-directory.png).
- Status: transfer and file presence are shown; the screenshots do not prove that EVE-NG recognizes the image or that a vSRX node boots.

### Image transfer

![Redacted terminal screenshot showing the vSRX image transfer completed](m01-vsrx-image-transfer.png)

### Image staged on EVE-NG

![EVE-NG terminal showing the vSRX image directory and file](m01-vsrx-image-staging-directory.png)

The directory shown in the staging screenshot is `vsrxng-21.31R1.9`, which does not match the image version `21.3R1.9`. Correct and verify the EVE-NG image directory and the disk filename required by the selected vSRX template, then apply EVE-NG permissions and boot a test node before marking setup complete. Keep both SRX nodes on the same verified image version.

## VMware allocation

The EVE-NG VM is configured with 16 GB RAM, 4 vCPU, and a 120 GB disk. Its VMware network adapter is shown as NAT. These are configured allocations, not measured usage; see the [environment plan](../../docs/environment-plan.md).
