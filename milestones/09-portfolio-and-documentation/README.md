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
