# Plugin architecture

Claude Code and Codex discover the same two independent skill directories. The command selects the **recipient family**. The host reads the selected instructions and writes the answer in the current conversation.

```mermaid
flowchart TD
    C["Claude Code"] --> CM["Claude plugin manifest"]
    G["Codex"] --> GM["Agent Plugins manifest"]
    CM --> S{"Which skill did the user select?"}
    GM --> S
    S -->|cld| A["skills/cld/SKILL.md"]
    S -->|gpt| B["skills/gpt/SKILL.md"]
    A --> AR["Claude references"]
    B --> BR["GPT references"]
    AR --> H["Host applies the workflow for the requested task"]
    BR --> H
    H --> R["Host returns the requested output"]
```

The branching in the diagram represents the user's choice. There is no separate router, model switch or automatic delivery to another provider. A standalone installation starts directly at the selected skill directory.

## Where behavior lives

| Responsibility | Claude | GPT and Codex |
|---|---|---|
| Workflow, scope and output modes | [SKILL.md](../skills/cld/SKILL.md) | [SKILL.md](../skills/gpt/SKILL.md) |
| General guidance and diagnostic checks | [Principles](../skills/cld/references/principles.md) | [Principles](../skills/gpt/references/principles.md) |
| Model differences and product controls | [Models](../skills/cld/references/models.md) | [Models](../skills/gpt/references/models.md) |
| Provider evidence and retrieval dates | [Sources](../skills/cld/references/sources.md) | [Sources](../skills/gpt/references/sources.md) |
| Examples and special cases | [Workflow examples](../skills/cld/SKILL.md) | [Contexts](../skills/gpt/references/contexts.md) |
| Codex discovery text | [Interface](../skills/cld/agents/openai.yaml) | [Interface](../skills/gpt/agents/openai.yaml) |

The [Claude marketplace entry](../.claude-plugin/marketplace.json) and [Codex marketplace entry](../.agents/plugins/marketplace.json) both resolve to the plugin root. The [Claude manifest](../.claude-plugin/plugin.json) and [Agent Plugins manifest](../plugin.json) carry matching plugin names and versions. Each standalone skill contains its own Markdown and Codex interface metadata.

## What gets checked

**During a rewrite**, the host has the original request, corrections and draft in the same conversation. It checks what the recipient would do, what they may change and what evidence counts as completion. The [workflow](workflow.md) shows how to correct a mismatch. Neither skill runs a local program or delegates this comparison to another model.

**In the repository**, the [CI workflow](../.github/workflows/test.yml) checks the manifests, marketplace paths, skill names, command metadata and presence of required reference files. It receives no user prompts. Maintainers evaluate changes to behavior with [paired examples](research/evaluation.md).

## Where a change belongs

- **A decision both skills make.** Check both workflows and test the same input against each. Keep the instructions each skill needs within its directory. A shared document under `docs/` would be missing from standalone installs.
- **A provider-specific behavior.** Update that skill's reference and local source record. A source ID has meaning only within its own skill.
- **A recurring failure.** Add an independently written fictional case to the evaluation guide and explain which action or decision should change. Check that the fix also preserves a nearby valid request.
- **A design hypothesis.** Record the rationale, limits and possible counterexamples in the [research notes](research/README.md) or a proposal. Measure the effect before claiming a benefit.

[Contribution guide](../CONTRIBUTING.md) · [Current workflow](workflow.md) · [Documentation](README.md)
