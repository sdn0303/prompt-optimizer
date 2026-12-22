# Prompt Optimizer documentation

Prompt Optimizer turns a rough request into instructions another assistant can act on. The **host** is the assistant writing the prompt. The **recipient** is the assistant the user intends to give it to. They can belong to different model families.

For installation and commands, start with the [project README](../README.md).

| What do you want to understand? | Read |
|---|---|
| What should a rewrite preserve, remove or leave open? | [Design principles](design-principles.md) |
| How does a request become a draft, review or handoff? | [Current workflow](workflow.md) |
| Which files control each skill, and what does CI verify? | [Plugin architecture](architecture.md) |
| When should a recipient show work in progress instead of asking the user to imagine it? | [Clarifying requests](clarification.md) |
| What evidence supports these choices, and what remains uncertain? | [Research reports](research/README.md) |

## One request, two distinct tasks

> In Claude Code, write a prompt for Codex to review how the calendar sorts events. Report only major regressions and leave the files unchanged.

```mermaid
flowchart LR
    U["User request"] --> H["Host uses gpt"]
    H --> P["Review prompt"]
    P --> D{"User sends it?"}
    D -->|Yes| R["Recipient reviews"]
    D -->|No| S["Draft only"]
```

The host can finish the rewrite without access to the code. The recipient needs the relevant code or diff and must respect both limits. The user controls whether the prompt ever reaches the recipient.

## Status

The [Claude instructions](../skills/cld/SKILL.md) and [GPT instructions](../skills/gpt/SKILL.md) define the behavior in this checkout. Neither skill loads this documentation as part of a request. The [evaluation guide](research/evaluation.md) distinguishes changes in prompt text from improvements in the recipient's work.
