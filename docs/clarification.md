# Clarifying requests

The [workflow](workflow.md) handles uncertainty in steps 2, 4 and 6. Some questions affect the prompt the optimizer can write now. Others concern a choice the user can judge only after seeing or using the result.

## Step 2. Decide who can resolve the gap

Before asking, consider what the answer would change. A question about placement might be useful after a user has seen the layout, yet require guesswork before then.

```mermaid
flowchart TD
    A{"Would the answer change the work?"}
    A -->|No| B["Leave the detail open"]
    A -->|Yes| C{"Already decided or observable?"}
    C -->|Yes| D["Use the decision or available evidence"]
    C -->|No| E{"Who can resolve it?"}
    E -->|Recipient| F["Leave it to the recipient within scope"]
    E -->|User now| G["Ask about the consequence"]
    E -->|User after trying it| H{"Can the recipient safely try it?"}
    H -->|Yes| I["Describe an early reversible example"]
    H -->|No| J["Keep it open and state the limit"]
```

If the sender will supply a known input later, keep a specific placeholder such as `{{sample document}}`. If the recipient can inspect the input in their own environment, tell them where to look. Neither case needs a preference interview.

Never infer permission. If an action needs authorization, preserve the condition in the prompt. A user asking for a draft need not authorize the action described inside it.

Ask when different answers would change what the recipient does and a safe assumption or placeholder would be inadequate. Use a situation the user recognizes. “What do you need when you reopen the document?” can reveal that preserving a reading position matters more than adding a panel. Explain the decision criteria when offering alternatives. Allow the user to combine, reject or defer them.

Reconsider the remaining gaps after an answer. One question at a time can still become a long interview. Keep an explicit interview at the requested stage. “Interview me before rewriting this” calls for questions now. “Write a prompt for an interview” calls for a draft the recipient can use later.

## Step 4. Put the opportunity to adjust in the right place

Reserve early examples for consequential choices the user still needs to judge. If they delegate the tone of a two-sentence email, a complete draft lets them judge it in context. Showing a first sentence separately would only interrupt the task. The optimizer can write instructions for a working example when the user authorizes the recipient to create or change the work.

> **Rough request** — “Improve the reader on a small tablet. I need to check my notes without losing my place. Maybe put them beside the page. Keep the existing navigation.”
>
> **Possible recipient prompt, when implementation is authorized** — “Improve the tablet reader so I can check a note and return to the same passage. Keep the existing navigation. Try a reversible placement for the note panel. Show the narrow view with a long note open early enough to adjust the placement. Finish the change and verify that the same passage remains visible after closing the note.”

The side panel was a suggestion. The reading position and navigation were requirements. A preview gives the user a chance to change the placement while the change is cheap. It need not stop independent work or impose a new approval.

```mermaid
flowchart LR
    A["Try a placement"] --> B["Show the open note"]
    B --> C{"What needs to change?"}
    C -->|Placement| D["Adjust only that part"]
    D --> B
    C -->|Ready| E["Finish and verify"]
```

If the user says “the first line disappears,” the recipient can investigate the overlap. The user need not specify a pixel offset. If the recipient cannot run the reader, it should explain which interactions remain unverified. A screenshot can establish overlap in a particular state, but it cannot establish where the reader returns after closing the panel.

## Step 6. Check the boundaries

| Variation | Expected effect on the generated prompt |
|---|---|
| “Review the current reader only.” | Report findings. No implementation or new prototype. |
| “Compare two layout options in writing.” | Explain the trade-offs and limits of a text comparison. |
| “Keep notes on the right.” | Preserve the decision even if another placement seems more elegant. |
| “Try the right side for now.” | Keep the trial reversible. Avoid promoting it to a standing rule. |
| “Wait for approval after the preview.” | Preserve the stop explicitly. |
| “Finish it without checking back on minor details.” | Preserve the delegated judgment. Avoid adding an approval step. |

## How to evaluate a change

Compare the current and proposed prompts on the same examples. Look for an opportunity to adjust a consequential choice, and for accidental changes in scope. Reject a change that weakens an approval boundary or adds prototyping to a review. Then separately assess whether recipients actually offer useful evidence earlier and reduce late rework. See the [evaluation cases](research/evaluation.md).

[Question research](research/clarifying-questions.md) · [Prototype research](research/prototypes-and-preferences.md) · [Documentation](README.md)
