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
    G --> H{"6. Does the draft preserve the request?"}
    H -->|Yes| I["7. Reply in the requested format"]
    H -->|No| J["Correct the affected instruction"]
    J --> H
    E --> I
```

## 1–3. Establish the task

Keep the named recipient, product, version and effort. If the named family conflicts with the selected skill, flag the mismatch. With no version, avoid inventing one. The Claude skill uses the current Claude model when known. Otherwise the skills use guidance for their respective families.

Identify the expected outcome, available inputs, permitted changes and evidence the user needs. Use the context first and leave decisions within the recipient's discretion open. Before asking a question or putting one in the draft, identify what the answer would change and how the user could know. If only the user can settle a consequential ambiguity now, ask one focused question about the situation or outcome. A required input the sender can add later can be marked with a specific placeholder such as `{{base commit}}`.

For a failed prompt, compare an expected result with an actual result. A missing attachment, inaccessible tool or denied permission calls for a different remedy from an ambiguous verb. A rewrite cannot supply access.

## 4–5. Draft for the recipient

Name the action. Separate attached material from instructions, choose a structure that fits the task and include a sequence only where order matters. Apply the relevant provider guidance after the task is clear. Keep suggestions for product or API settings outside the text to paste.

If the user needs experience to judge an open choice, [match the evidence to the decision](clarification.md). In a conversation, use the latest answer to make one interpretation concrete enough to correct. If changes to that item are authorized, show a representative interaction early and continue unless the user requested a stop. Keep pending decisions separate from independent work.

> **Input** — “For Codex, tighten this up. Just the prompt. Look at this diff, only major bugs with saving, no edits. Last time I got lots of style comments.”
>
> **Possible output** — “Review this diff for major defects in saving files. For each finding, identify the affected code, the conditions that trigger the defect and its effect on saved data. Report only major defects. Leave all files unchanged.”

The earlier style comments explain the user's concern. The severity filter captures the desired behavior without an extra list of things to avoid.

## 6–7. Check the effect and return the result

Read the draft as the recipient would. Compare the first action, the next decision and the evidence of completion with the original request and later corrections. Fix any mismatch before returning the prompt. Keep this check internal when the user asks for the prompt alone.

| Original request | A change that would matter |
|---|---|
| Report only major regressions. Leave files unchanged. | The draft asks for fixes or adds a separate list of minor issues. |
| Process 10,000 rows in two seconds. | The rewrite loses the row count or relaxes the time limit. |
| Tests passed. Device restore is unverified. | A handoff claims that device restore succeeded. |
| Let me try the layout and keep working. | A preview becomes a mandatory approval step or replaces the full deliverable. |

| User asks for | Return |
|---|---|
| A prompt only | One copyable prompt in chat. Saving, sending or running it requires separate authorization. |
| A review of the prompt | Findings within the requested scope, ordered by impact. Include a rewrite only if requested. |
| A diagnosis | The likely reason for the gap, the supporting observation and the smallest useful remedy |
| A handoff | Decisions, exclusions, current state, failed attempts, evidence and remaining work. For a resume, reuse history and identify fallback sources. For a fresh chat, include the essential context or accessible references. |
| Standing instructions | Recurring decisions and their scope. Keep temporary status and one-time approvals in the task. |

When a prompt already does the job, say so. If the user specifies an output format, honor it.

[Design principles](design-principles.md) · [Clarifying requests](clarification.md) · [Documentation](README.md)
