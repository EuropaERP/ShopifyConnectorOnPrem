---
name: al-spec-create
description: 'Create or revise the canonical AL technical specification through AL Spec Agent, preserving approved architecture and human approval.'
disable-model-invocation: true
---
Query AL only. Do not compile, build, restore dependencies, rename symbols or start captures. Request implementation/Triage evidence when needed.

The Chat contract governs tool availability even when older skills describe broader tools.
Preserve existing artifact write limits, independent review and human handoff gates.
AL MCP aliases here are examples: inspect the actual catalog and adapt exact selectors; never broaden them to a whole AL server.


## Copilot Chat AL tooling contract

Profile: **bc28**, GitHub Copilot Chat in VS Code only. Before your first tool, dependency or evidence decision under this profile, read [the Chat tool contract](../docs/framework/copilot-chat-al-tooling.md). Apply its role scope, optional-provider rules, compatibility checks and evidence limits; reuse it within this invocation. A declared tool is not proof it is installed. Preserve the original human gates.

Write the canonical specification in the existing plans folder. Propose missing dependencies; only the implementation/setup owner changes app.json or downloads symbols. An uncertain test dependency does not prevent drafting the spec; retain unresolved facts in Open Questions.


# AL specification entrypoint

Use `al-spec-agent` for `${input:req_name}` (complexity `${input:Complexity}`).
Read and follow [the canonical specification contract](../agents/al-spec-agent.agent.md)
in full before authoring. This entrypoint does not define another specification
workflow. Resolve the role link from this installed prompt's directory.

Pass the approved requirement/architecture, current spec path if revising, and
any Architect-assigned scope. If this host cannot route to the named custom agent,
read that same role contract in the current session and state the routing limit;
do not claim another agent executed. Preserve the role's write scope and approval
gate. For single-spec the output remains `.github/plans/{req_name}/{req_name}.spec.md`.
For multi-spec pass one assigned SPEC-ID, its exact output path from the approved
architecture, architecture revision and required approved predecessor contracts.
Do not change the root requirement name to the unit slug or write an aggregate
spec. Follow approved authoring groups and preserve both dependency types. Return
the assigned spec for current joint consistency review and human approval.
