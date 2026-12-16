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
