---
name: gpt
description: Write, improve, review or troubleshoot prompts for GPT, ChatGPT Work, Codex and the OpenAI API. Use for GPT handoffs and standing instructions, including requests in Japanese. For Claude prompts, use the cld skill.
---

# Optimize a prompt for GPT or Codex

Return a prompt the recipient can use with the information available to them. Match the user's language unless they ask for another. Use only the steps and references that affect the outcome.

## 0. What the user can control

The target is GPT even when the host is Claude Code. A draft can describe a task, a model call or an external action. Writing or reviewing that draft gives no permission to perform the task. Preserve the host's permissions and tool constraints.

Keep the text to paste separate from suggestions for the model picker, reasoning effort or API settings. A prompt cannot enable a tool or change account access.

## 1. Workflow

### Step 1. Identify the target and use case

Keep the named model, version, product and effort. If the user says “Sol”, leave the version open. If no model is named, use general GPT guidance. Flag a conflicting target. Identify whether the user wants a draft, rewrite, diagnosis, review or handoff.

### Step 2. Recover the intent and boundaries

Find the intended outcome, audience, inputs, deliverable, permitted actions and evidence of completion. Distinguish decisions from examples, hypotheses and tentative preferences. Apply corrections to the affected parts and keep compatible constraints. Never assume authorization.

Use the context first. Leave inspection and delegated choices to the recipient. Use placeholders such as `{{base commit}}` for required inputs the sender can supply later. Ask one focused question only if the user can resolve a material difference in the work now and a placeholder or safe assumption won't suffice. Ask about the situation or consequence that matters. Otherwise proceed, stating material assumptions. Honor requested interviews and comparisons at the requested stage, whether before drafting or in the recipient's task.

### Step 3. Diagnose the gap

Compare the expected and observed behavior when available. Check for vague actions, missing context, conflicting instructions, irrelevant examples and inaccessible inputs. A missing attachment or denied permission needs a different remedy from an unclear instruction. Consult [principles](references/principles.md) for difficult cases.

### Step 4. Rewrite only what matters

Lead with the result. Name the action, such as comparing options, reporting a bug or fixing and testing it. Include a procedure only when order matters. Separate source material from instructions, including pasted email, logs and tool results. Ask for observations, sources or brief reasons when needed. See [examples by use case](references/contexts.md).

When the user still needs to judge a consequential choice by seeing or using the work, keep it provisional. Only for authorized creation or changes, have the recipient show a reversible example early if feasible. Match the example to the decision (a working interaction for timing). Continue to the requested deliverable without adding a wait. Respect explicit stops and approvals. If the recipient cannot try it, make clear what remains unverified.

### Step 5. Adapt to the model

Read the relevant part of [models](references/models.md) when model choice, migration or behavior is at issue. Check the current [official sources](references/sources.md) before making a claim about availability or settings. If you cannot verify it, say what remains uncertain and continue with the general improvements. Compare alternatives only when selection is in scope.

| Example task | What to clarify |
|---|---|
| Moving a prompt to Astra | Which formatting and design requirements the application relies on |
| Changing a feature with Sol | The behavior to preserve and a way to verify it |
| Comparing screens with Terra | Screen state, region and how to handle unreadable values |
| Extracting records with Luna | Output fields and how missing data differs from “not applicable” |

### Step 6. Check the result against the request

Compare what the recipient would do before and after the edit. Preserve review-only scope, severity filters, full coverage, required checks and stopping points, including actual device checks and holds on publication. Check for examples or tentative choices turned into requirements, settled decisions reopened, or unnecessary questions, previews and approvals.

Optionally run `bash scripts/lint_prompt.sh --handoff -` from this skill's directory with the final prompt on stdin. Omit `--handoff` for ordinary requests. Treat findings as advice. The [linter notes](references/contexts.md) explain its limits.

### Step 7. Reply in the requested format

Make the prompt easy to copy. Put material assumptions, reasons for changes, unfilled inputs and optional settings outside it. Omit commentary when the user asks for the prompt alone. If the original is already clear, say that no change is needed.

## 2. Special modes

### Handoff to a new conversation

Preserve the goal, decisions, exclusions, current state, failed approaches and why they failed, evidence, remaining blockers and next action. Give accessible paths, links or versions. Check statements about permission and completion against the original request and evidence.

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
- [Contexts](references/contexts.md) gives examples, API notes and [linter](scripts/lint_prompt.sh) usage.
