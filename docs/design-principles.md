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

Consider a volunteer preparing a calendar of community events.

| User's wording | What the rewrite should preserve |
|---|---|
| “People keep missing the start time.” | The observed problem. Its cause is still open. |
| “Maybe use a larger font.” | A suggestion to consider. |
| “Use the existing typeface.” | A constraint on the design. |
| “Try grouping events by week for now.” | Permission to try an arrangement and revise it later. |
| “Keep the weekly groups.” | A decision that closes the question. |
| “Actually, just tell me which times are hard to find.” | A narrower deliverable. Compatible earlier requirements still apply. |

When two interpretations lead to substantially different actions, surface the distinction. Inferring a purpose can clarify a vague phrase. It cannot turn a request to investigate into permission to edit.

## Keep the person in control

The user may want to decide the trade-off while leaving the implementation to the recipient. Explain the consequence they can evaluate. For example, “Will visitors take a copy home or read it from across the room?” can clarify how large the text needs to be.

Avoid prescribing an interview, a fixed number of alternatives or an approval after every step. Preserve an explicit request for any of those. Keep personal reporting preferences in the context where they belong.

[Current workflow](workflow.md) · [Research on intent and context](research/intent-and-context.md) · [Documentation](README.md)
