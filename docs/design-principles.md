# Design principles

A useful rewrite makes the user's goal easier to act on while preserving the decisions the user has made. It can leave meaningful choices open.

## Understand, elicit, design, adapt

These four concerns explain the design. They can all fit in a single rewrite. A simple request may need no changes.

```mermaid
flowchart TD
    U["Understand the outcome and limits"] --> Q{"Would missing information change the work?"}
    Q -->|Yes| E["Elicit the missing distinction"]
    Q -->|No| D["Design the recipient's task"]
    E --> D
    D --> A["Adapt to the named recipient"]
    A --> C{"Does the meaning still match?"}
    C -->|No| F["Correct the changed instruction"]
    F --> C
    C -->|Yes| R["Return the requested output"]
```

**Understand.** Read the request in context. Keep the outcome, audience, useful reasons, inputs, limits and evidence of completion. Distinguish the user's decisions from a prior assistant's proposals. Apply corrections to the part they change.

**Elicit.** Identify the specific distinction that would affect the work. The conversation may already answer it. Ask when the user can settle a consequential question now. For a preference that depends on seeing or using the result, [plan how the recipient can make that judgment possible](clarification.md).

**Design.** Write the action and what success looks like. Leave the means open where the user delegates them. A named method, required check or stopping point stays in force. A shorter prompt is useful only if the recipient can still do the right work.

**Adapt.** Choose guidance for the recipient's product and model. Formatting, examples and the order of instructions can change. A model's tendencies never grant permission, lower a required standard or override a reporting limit.

## How to read an ambiguous request

Consider a product owner asking for help with a slow search screen.

| User's wording | What the rewrite should preserve |
|---|---|
| “People lose their place when they go back.” | The observed problem. Speed may be unrelated. |
| “Maybe a cache would help.” | A possible explanation or approach, still open to investigation. |
| “Use the existing cache.” | A chosen implementation constraint. |
| “We can try the side panel for now.” | Consent to try that choice within the agreed scope. Its final disposition is still open. |
| “Keep the panel on the right.” | A decision. A general preference for exploration cannot reopen it. |
| “Actually, just tell me where it breaks.” | A narrower deliverable. Compatible earlier requirements still apply. |

When two interpretations lead to substantially different actions, surface the distinction. Inferring a purpose can clarify a vague phrase. It cannot turn a request to investigate into permission to edit.

## Keep the person in control

The user may want to decide the trade-off while leaving the implementation to the recipient. Explain the consequence they can evaluate. For example, “Should a draft started on a phone be available on a laptop?” can settle a requirement before anyone chooses a storage mechanism.

Avoid prescribing an interview, a fixed number of alternatives or an approval after every step. Preserve an explicit request for any of those. Keep personal reporting preferences in the context where they belong.

[Current workflow](workflow.md) · [Research on intent and context](research/intent-and-context.md) · [Documentation](README.md)
