# Evidence library

Add evidence after collecting it in an actual EVE-NG run. Record the test or incident ID, timestamp, device and vantage point, commands or traffic source, and topology revision. For screenshots, include a caption that identifies what they show.

| Folder | Evidence |
| --- | --- |
| [environment/](environment/README.md) | EVE-NG and image setup |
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
