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
    A --> AR["Claude references and linter"]
    B --> BR["GPT references and linter"]
    AR --> R["Host returns the result"]
    BR --> R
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

The [Claude marketplace entry](../.claude-plugin/marketplace.json) and [Codex marketplace entry](../.agents/plugins/marketplace.json) both resolve to the plugin root. The [Claude manifest](../.claude-plugin/plugin.json) and [Agent Plugins manifest](../plugin.json) carry matching plugin names and versions. Each skill can also be copied with its own references and scripts.

## What the linters can check

Each Bash script validates arguments and opens the input file or uses standard input. It passes text directly to one awk process. The [Claude rules](../skills/cld/scripts/lint_prompt.awk) and [GPT rules](../skills/gpt/scripts/lint_prompt.awk) produce text or JSON. Claude keeps findings for line ordering and can include excerpts. GPT emits fixed messages as it reads. Each skill ships its own scripts so a standalone installation has no dependency on its sibling.

| | [Claude linter](../skills/cld/scripts/lint_prompt.sh) | [GPT linter](../skills/gpt/scripts/lint_prompt.sh) |
|---|---|---|
| Workflow | Run when shell access is available. Review findings against the request. | Optional. Use the handoff checks for a new conversation. |
| Model label | Selects applicable checks | Informational |
| Examples | Overemphasis, reasoning requests, literal review filters | Malformed tags, unclosed blocks, unfilled fields |
| Exit status | 0 without errors, 1 for an error finding, 2 for usage or input errors | 0 for nonempty input even with warnings, 1 for empty input, 2 for usage or input errors |

For instance, a linter may flag a narrow review filter that the user explicitly requires. Keep the filter. Conversely, a prompt can pass every text check while turning an investigation into an unauthorized edit.

## Where a change belongs

- **A decision both skills make.** Check both workflows and test the same input against each. Keep the instructions each skill needs within its directory. A shared document under `docs/` would be missing from standalone installs.
- **A provider-specific behavior.** Update that skill's reference and local source record. A source ID has meaning only within its own skill.
- **A repeatable text pattern.** Change the relevant script and its [Claude tests](../skills/cld/scripts/test_lint_prompt.sh) or [GPT tests](../skills/gpt/scripts/test_lint_prompt.sh). Decisions about a person's intent require examples that go beyond pattern matching.
- **A design hypothesis.** Record the rationale, limits and possible counterexamples in the [research notes](research/README.md) or a proposal. Measure the effect before claiming a benefit.

[Contribution guide](../CONTRIBUTING.md) · [Current workflow](workflow.md) · [Documentation](README.md)
