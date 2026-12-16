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
