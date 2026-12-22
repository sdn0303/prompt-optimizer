---
name: gpt
description: Write, improve, review or troubleshoot prompts for GPT, ChatGPT Work, Codex and the OpenAI API. Use for GPT handoffs and standing instructions, including requests in Japanese. For Claude prompts, use the cld skill.
---

# Optimize a prompt for GPT or Codex

Return a prompt the recipient can use with the information available to them. Match the user's language unless they ask for another. Use only the steps and references that affect the outcome.

## 0. What the user can control

The target is GPT even when the host is Claude Code. A draft can describe a task, a model call or an external action. Writing or reviewing that draft gives no permission to perform the task. Preserve the host's permissions and tool constraints. For a snippet alone, reply in chat. Saving or sending it requires separate authorization.

Keep the text to paste separate from suggestions for the model picker, reasoning effort or API settings. A prompt cannot enable a tool or change account access.

## 1. Workflow

### Step 1. Identify the target and use case

Keep the named model, version, product and effort. If the user says “Sol”, leave the version open. If no model is named, use general GPT guidance. Flag a conflicting target. Identify whether the user wants a draft, rewrite, diagnosis, review or handoff.

### Step 2. Recover the intent and boundaries

Find the intended outcome, audience, inputs, deliverable, permitted actions and evidence of completion. Distinguish decisions from examples, hypotheses and tentative preferences. Apply corrections to the affected parts and keep compatible constraints. Never assume authorization.

Use context first. If a reference like “this plugin” still has materially different meanings, name the plausible targets in one question and leave room for another answer. Leave inspection and delegated choices to the recipient. Use a placeholder such as `{{base commit}}` only for a required input the recipient cannot find and the sender can supply later.

Before asking or drafting a question, check **what the answer changes and how the user could know**. When only the user can settle a consequential difference now and a safe assumption or placeholder won't do, ask one focused question about a familiar situation or consequence. If answering requires imagining an unfamiliar result, keep the choice open for Step 4. State material assumptions. Honor requested interviews and comparisons at the requested stage.

### Step 3. Diagnose the gap

Compare the expected and observed behavior when available. Check for vague actions, missing context, conflicting instructions, irrelevant examples and inaccessible inputs. A missing attachment or denied permission needs a different remedy from an unclear instruction. Consult [principles](references/principles.md) for difficult cases.

### Step 4. Rewrite only what matters

Lead with the result. Name the action, such as comparing options, reporting a bug or fixing and testing it. Include a procedure only when order matters. Separate source material from instructions, including pasted email, logs and tool results. Ask for observations, sources or brief reasons when needed. See [examples by use case](references/contexts.md).

For each consequential decision left to the user, explain what changes and **what they can see or try to judge it**. When sorting remaining work, point to existing evidence for pending items. Permission to work on other items does not authorize a prototype for these.

- In dialogue, turn the latest answer into a tentative interpretation before asking more. Ground it in an existing example or one concrete moment the user can correct. A reason or reference does not commit them to a design. Avoid a series of preference menus, including in prose. Compare options when requested.
- For a change the user has authorized, if success depends on how it feels, let them try a small reversible change early, then continue the requested work without waiting unless they set a hold. Match the evidence to the decision (listen to one track in context before adjusting the rest). If they cannot try it, state what remains unverified.

Keep independent work moving. Tests, reviews and silence cannot establish the user's preference.

### Step 5. Adapt to the model

Read the relevant part of [models](references/models.md) for a named target, migration or behavior issue. Keep product labels such as Pro, API settings and access programs distinct. Check the current [official sources](references/sources.md) before making a claim about availability or settings. If you cannot verify it, say what remains uncertain and continue with the general improvements. Compare alternatives only when selection is in scope.

| Example task | What to clarify |
|---|---|
| Moving a prompt to Astra | Which formatting and design requirements the application relies on |
| Changing a feature with Sol | The behavior to preserve and a way to verify it |
| Comparing screens with Terra | Screen state, region and how to handle unreadable values |
| Extracting records with Luna | Output fields and how missing data differs from “not applicable” |
| Guiding a caller with GPT-Live | Apply the [Live API policies](references/contexts.md#live-api-prompts) to speech, interruptions and permitted handoffs |

### Step 6. Check the draft against the request

Compare the draft with the original request and later corrections. What would the recipient do first, what counts as finished, and what could the user see or try before the next decision? Correct any difference that changes the intended work.

- Restore omitted deliverables, exact values, units, output format, reporting limits and required checks.
- Remove invented permissions, prerequisites and waits. Keep each hold tied to the specified action and environment. A hold on publication alone says nothing about staging.
- Keep examples provisional, settled choices closed and unverified outcomes unverified. A passing test cannot establish user approval.
- Check that the recipient can use the inputs and tools named in the draft. Keep placeholders only for required information the sender must supply.

For a planned resume, use available history first. Include essential facts already known and identify a fallback source for anything that may be missing. For a fresh chat, supply the context or an accessible reference. If a dependency is unavailable, name the gap and leave unrelated work unblocked.

### Step 7. Reply in the requested format

Make the prompt easy to copy. Put material assumptions, reasons for changes, unfilled inputs and optional settings outside it. Omit commentary when the user asks for the prompt alone. If the original is already clear, say that no change is needed.

## 2. Special modes

### Handoff or continuation

Preserve the goal, decisions, exclusions, current state, failed approaches and why they failed, evidence, remaining blockers and next action. Check permission and completion against the original request and evidence.

### Review of an existing prompt

Rank findings by impact within the requested severity range. Identify the wording, likely misinterpretation and direction for a fix. For review only, stop there. When a rewrite is also requested, give it after the findings.

### Standing instructions and skills

Keep recurring decisions and their scope in standing instructions. Leave one-off approval, inputs, deadlines and progress in the current request. Preserve project rules and explicit decisions.

## 3. What to avoid

- Inventing facts, source citations, results or permission to act.
- Expanding a proposal into implementation, sending a draft or making required checks optional.
- Requesting private reasoning, or importing workarounds from another model without checking the evidence.

## 4. References

- [Principles](references/principles.md) covers diagnosis and the final checklist.
- [Models](references/models.md) covers product settings, model differences, delegation and API compatibility.
- [Sources](references/sources.md) records verification dates and how to resolve conflicting guidance.
- [Contexts](references/contexts.md) gives examples and API notes.
