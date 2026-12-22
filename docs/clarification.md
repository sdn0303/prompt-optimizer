# Clarifying requests

The [workflow](workflow.md) handles uncertainty in steps 2, 4 and 6. Some questions affect the prompt the optimizer can write now. Others concern a choice the user can judge only after seeing or using the result.

## Step 2. Can the user judge the choice yet?

Before asking, consider what the answer would change. Asking about lettering before the user has seen a label may force them to guess.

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

Ask when different answers would change what the recipient does and a safe assumption or placeholder would be inadequate. Use a situation the user recognizes. “Where will people read this sign?” can reveal a viewing distance that matters more than a choice of font. Explain the decision criteria when offering alternatives. Allow the user to combine, reject or defer them.

If several targets remain plausible after checking the available context, name the alternatives and ask which one the user means before drafting instructions that depend on the answer.

Apply the same test to questions in the draft and to later turns. An interview can become a sequence of menus even when each reply has one question. Keep an explicit interview at the requested stage. “Interview me before rewriting this” calls for questions now. “Write a prompt for an interview” calls for a draft the recipient can use later.

### When creating an example is out of scope

Suppose a user asks for an interview about a community garden sign and rules out making a draft. They say visitors often walk past the entrance. Ask about the moment visitors need help.

> “It sounds as though people need to spot the gate from the street. Where do they usually miss the turn?”

If the answer is already available, use it. A visitor who finds the gate but cannot tell whether the garden is open needs different information. Both problems can be explored within the interview.

## Step 4. Put the opportunity to adjust in the right place

Reserve early examples for consequential choices the user still needs to judge. If they delegate the tone of a two-sentence email, a complete draft lets them judge it in context. Showing a first sentence separately would only interrupt the task. The optimizer can write instructions for a working example when the user authorizes the recipient to create or change the work.

> **Rough request** — “Make a set of seed exchange labels. The names have to be easy to read. Maybe use all caps. Keep the packet size.”
>
> **Possible recipient prompt** — “Design the full set of seed exchange labels at the existing packet size. Try all caps on a sample with the longest plant name. Show it at print size early enough to adjust the lettering. Finish the set and check that every name fits.”

Capitalization is open to revision. The packet size is fixed. A sample makes it possible to spot a problem before repeating it across the set.

```mermaid
flowchart LR
    A["Try a lettering style"] --> B["Show a sample at print size"]
    B --> C{"Did the user require a stop here?"}
    C -->|Yes| F["Pause the affected work"]
    C -->|No| D["Continue and incorporate feedback if it arrives"]
    D --> E["Finish and verify"]
```

If the user says “the words run together,” the recipient can adjust the spacing. The user need not specify a measurement. A digital proof can reveal clipped text. Readability on a printed packet still needs a physical check.

## Step 6. Check the boundaries

Read the next exchange from the user's side. For each consequential choice left to them, identify what they will be able to inspect or try at that point. Use existing evidence when the user has not authorized a change. If the evidence is out of reach, describe the gap and continue the parts that do not depend on it.

| Variation | Expected effect on the generated prompt |
|---|---|
| “Review the labels only.” | Report findings. No implementation or new prototype. |
| “Compare two layout options in writing.” | Explain the trade-offs and limits of a text comparison. |
| “Use all caps.” | Preserve the decision even if another style seems more elegant. |
| “Try all caps for now.” | Keep the trial reversible. Avoid promoting it to a standing rule. |
| “Wait for approval after the preview.” | Preserve the stop explicitly. |
| “Finish it without checking back on minor details.” | Preserve the delegated judgment. Avoid adding an approval step. |

## How to evaluate a change

Compare the current and proposed prompts on the same examples. Look for an opportunity to adjust a consequential choice, and for accidental changes in scope. Reject a change that weakens an approval boundary or adds prototyping to a review. Then separately assess whether recipients actually offer useful evidence earlier and reduce late rework. See the [evaluation cases](research/evaluation.md).

[Question research](research/clarifying-questions.md) · [Prototype research](research/prototypes-and-preferences.md) · [Documentation](README.md)
