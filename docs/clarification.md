# Clarifying requests

The [workflow](workflow.md) handles uncertainty in steps 2, 4 and 6. Some questions affect the prompt the optimizer can write now. Others concern a choice the user can judge only after seeing or using the result.

## Step 2. Can the user judge the choice yet?

Before asking, consider what the answer would change. A question about placement might be useful after a user has seen the layout, yet require guesswork before then.

```mermaid
flowchart TD
    A{"Would the answer change the work?"}
    A -->|No| B["Proceed within scope"]
    A -->|Yes| C{"Can the recipient resolve it from context, inspection or delegated judgment?"}
    C -->|Yes| B
    C -->|No| D{"Can the user answer from experience or information they have?"}
    D -->|Yes| E{"Does the decision have to be made now?"}
    E -->|Yes| F["Ask about the situation or consequence"]
    E -->|No| G["Keep a placeholder or a reversible assumption"]
    D -->|No| H{"What evidence is within scope?"}
    H -->|Existing material| I["Point to the relevant moment or a concrete example"]
    H -->|Change authorized for this item| J["Show a small reversible example early and continue within scope"]
    H -->|Unavailable| K["Keep the choice open and explain the limit"]
    I --> L["Use feedback to revise the relevant part"]
    J --> L
```

Use a specific placeholder such as `{{sample document}}` only for a required input that the recipient cannot find and the sender can supply later. If the recipient can inspect the input, tell them where to look. For a resumed conversation, use its history first and identify a fallback if available. A fresh chat needs the essential facts or an accessible reference. Neither case calls for asking the user to reconstruct information the recipient can retrieve.

Never infer permission. If an action needs authorization, preserve the condition in the prompt. A user asking for a draft need not authorize the action described inside it.

Ask when different answers would change what the recipient does and a safe assumption or placeholder would be inadequate. Use a situation the user recognizes. “What do you need when you reopen the document?” can reveal that preserving a reading position matters more than adding a panel. Explain the decision criteria when offering alternatives. Allow the user to combine, reject or defer them.

An ambiguous target can be worth a question. If a user mentions a tool while asking about “this plugin,” check the work context. If the named tool and the current project remain equally plausible subjects, ask which to investigate before writing a detailed brief.

Apply the same test to questions in the draft and to later turns. An interview can become a sequence of menus even when each reply has one question. Keep an explicit interview at the requested stage. “Interview me before rewriting this” calls for questions now. “Write a prompt for an interview” calls for a draft the recipient can use later.

### When creating an example is out of scope

Suppose the user wants a conversation about a portfolio site, rules out mockups and likes the playful interaction on a reference site. Asking them to pick a camera system still requires them to imagine the experience. Use the reference to make one interpretation easy to correct.

> “My working idea is that exploring the space should reveal a project. Which moment on the reference site made you want to keep exploring?”

If the user has already described that moment, incorporate it in the next draft. Leave the camera open. A reference can establish what the user enjoyed without committing them to the entire design.

## Step 4. Put the opportunity to adjust in the right place

Reserve early examples for consequential choices the user still needs to judge. If they delegate the tone of a two-sentence email, a complete draft lets them judge it in context. Showing a first sentence separately would only interrupt the task. The optimizer can write instructions for a working example when the user authorizes the recipient to create or change the work.

> **Rough request** — “Improve the reader on a small tablet. I need to check my notes without losing my place. Maybe put them beside the page. Keep the existing navigation.”
>
> **Possible recipient prompt, when implementation is authorized** — “Improve the tablet reader so I can check a note and return to the same passage. Keep the existing navigation. Try a reversible placement for the note panel. Show the narrow view with a long note open early enough to adjust the placement. Finish the change and verify that the same passage remains visible after closing the note.”

The side panel was a suggestion. The reading position and navigation were requirements. A preview gives the user a chance to change the placement while the change is cheap. It need not stop independent work or impose a new approval.

```mermaid
flowchart LR
    A["Try a placement"] --> B["Show the open note"]
    B --> C{"Did the user require a stop here?"}
    C -->|Yes| F["Pause the affected work"]
    C -->|No| D["Continue and incorporate feedback if it arrives"]
    D --> E["Finish and verify"]
```

If the user says “the first line disappears,” the recipient can investigate the overlap. The user need not specify a pixel offset. If the recipient cannot run the reader, it should explain which interactions remain unverified. A screenshot can establish overlap in a particular state, but it cannot establish where the reader returns after closing the panel. A passing test can establish the return position. Only user feedback establishes whether the interaction feels right.

## Step 6. Check the boundaries

Read the next exchange from the user's side. For each consequential choice left to them, identify what they will be able to inspect or try at that point. A list of pending decisions can point to an existing screen and the action that reveals the difference. If only the other items are cleared for implementation, leave the pending items untouched. If the evidence is out of reach, describe the gap and continue the parts that do not depend on it.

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
