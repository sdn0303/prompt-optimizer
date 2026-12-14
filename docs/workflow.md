# Current workflow

The [Claude skill](../skills/cld/SKILL.md) and [GPT skill](../skills/gpt/SKILL.md) describe seven steps. First identify what the user wants from the optimizer. “Review my prompt” and “write a prompt that asks for a review” call for different outputs.

```mermaid
flowchart TD
    A["1. Identify recipient and task"] --> B["2. Recover intent and limits"]
    B --> C["3. Diagnose gaps"]
    C --> D{"What did the user request?"}
    D -->|Findings only| E["Rank the relevant issues"]
    D -->|Draft or revision| F["4. Write the necessary instructions"]
    F --> G["5. Apply relevant model guidance"]
    G --> H["6. Check meaning and lint as applicable"]
    H --> I["7. Reply in the requested format"]
    E --> I
```

## 1–3. Establish the task

Keep the named recipient, product, version and effort. If the named family conflicts with the selected skill, flag the mismatch. With no version, avoid inventing one. The Claude skill uses the current Claude model when known. Otherwise the skills use guidance for their respective families.

Identify the expected outcome, available inputs, permitted changes and evidence the user needs. Use the context first and leave decisions within the recipient's discretion open. If the user can resolve a consequential ambiguity now, ask one focused question about the situation or outcome. A required input the sender can add later can be marked with a specific placeholder such as `{{base commit}}`.

For a failed prompt, compare an expected result with an actual result. A missing attachment, inaccessible tool or denied permission calls for a different remedy from an ambiguous verb. A rewrite cannot supply access.

## 4–5. Draft for the recipient

Name the action. Separate attached material from instructions, choose a structure that fits the task and include a sequence only where order matters. Apply the relevant provider guidance after the task is clear. Keep suggestions for product or API settings outside the text to paste.

If the user needs to try the work to judge an open choice, check whether a reversible example fits the task. Where it does, ask the recipient to show it while changes are easy. Keep the requested final delivery and any approval boundaries.

> **Input** — “For Codex, tighten this up. Just the prompt. Look at this diff, only major bugs with saving, no edits. Last time I got lots of style comments.”
>
> **Possible output** — “Review this diff for major defects in saving files. For each finding, identify the affected code, the conditions that trigger the defect and its effect on saved data. Report only major defects. Leave all files unchanged.”

The earlier style comments explain the user's concern. The severity filter captures the desired behavior without an extra list of things to avoid.

## 6–7. Check the effect and return the result

Compare what the recipient could do before and after the edit. Preserve the difference between what to inspect and what to report. Keep explicit checks, holds on publishing and limits on action. A [linter](architecture.md#what-the-linters-can-check) can flag patterns, but the original request determines whether an edit is correct.

| User asks for | Return |
|---|---|
| A prompt only | One copyable prompt, without a change log or settings advice |
| A review of the prompt | Findings within the requested scope, ordered by impact. Include a rewrite only if requested. |
| A diagnosis | The likely reason for the gap, the supporting observation and the smallest useful remedy |
| A handoff | Decisions, exclusions, current state, failed attempts, evidence, remaining work and references the next recipient can access |
| Standing instructions | Recurring decisions and their scope. Keep temporary status and one-time approvals in the task. |

When a prompt already does the job, say so. If the user specifies an output format, honor it.

[Design principles](design-principles.md) · [Clarifying requests](clarification.md) · [Documentation](README.md)
