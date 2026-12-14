# Model differences and selection

Checked 2026-12-13 JST. See [sources.md](sources.md) for the scope of each check. Use this guide when a model is named or choosing one is in scope. Examples illustrate how to adapt the request. They do not predict relative performance on the user's account.

## Product controls

| Product | What to check |
|---|---|
| Chat | The GPT-6.2 option uses a conversational Sol variant with Instant and Thinking choices. The 6 Pro label refers to GPT-6 Pro. Verify the plan and picker. (S3) |
| Work and Codex desktop | Check the composer. If the Power slider appears, open Advanced. Account, workspace and saved choices can change the selection. (S2, S3) |
| Codex CLI and IDE | Check `/model` in the CLI or the IDE picker. ChatGPT login requires CLI 0.177.1 or later for GPT-6.3 Astra. The bundled default in CLI 0.177.3 was 6.3 Astra. Check the current session. (S2, S3, S28) |
| API | Check the model, SDK and endpoint before suggesting a setting. (S15) |

Start with the current effort. Light corresponds to Low in the task examples. Medium can suit planning. Consider High or Extra High for deeper analysis. Confirm that Max or Ultra is offered. Ultra can use subagents. Specify answer length in the prompt. (S2–S5)

## Choosing a model

OpenAI suggests GPT-6.2 Sol as a starting point for many Work and Codex tasks, and medium effort for many API tasks. These examples apply when selection is open. Keep any explicit target or cost limit. (S4)

| Target | Examples of effort by task | Information to include |
|---|---|---|
| GPT-6.3 Astra | Low for a polished deliverable with a known style, Medium for a visual redesign, Extra High for competing hypotheses | Constraints, primary sources, observations that distinguish explanations |
| GPT-6.2 Sol | Medium for a feature or document, Extra High for iterative changes with tests | Reproduction, behavior to preserve, acceptance checks |
| GPT-6.1 Terra | Medium for screen navigation and focused fixes | Screens, states, visible values, permitted actions |
| GPT-6 Luna | Low for fixed fields, Extra High for prioritization with clear constraints | Boundaries, schema, missing values |

## GPT-6.3 Astra

Consider Astra for work spanning services, visual design or conflicting evidence. Start with the existing prompt. Try removing broad formatting, coding or design preferences individually. Keep the application's actual requirements. (S4, S7, S10, S30)

- For disagreement, ask for a check against the primary evidence. Identify what would change the conclusion.
- For autonomous work, state the success condition, authorized alternatives and decisions reserved for the user. Ask before substituting a different deliverable. Finish unrelated work if one step fails.
- For external writing, name the reader and purpose. Keep private project notes out of the result.
- For visual motion, specify what to observe between frames as well as the final state.

**Example** — “Reproduce and fix the annotation drift during a vertical drag. Check alignment during movement, the final position and Undo. Identify any state you could not observe.”

## GPT-6.2 Sol

For everyday coding, document work and planning across sources, supply the relevant inputs and a way to verify completion. Identify the authoritative source when inputs disagree. Separate Astra observations from family-wide advice in the 6.2 guide. (S1, S4, S8, S11)

**Example** — “Review this diff for changes that would prevent reading the existing save format. Report only those regressions with the affected lines and triggering conditions. Leave files unchanged.”

## GPT-6.1 Terra

For charts, technical drawings, screens, product photos or prose editing, identify the region and state that matter. Say what to do if a value is unreadable. Confirm the available tools and allowed changes before describing an interactive task. (S2, S12)

**Example** — “Compare the screenshots at the same width. List clipped buttons and unreadable labels by screen. Leave click behavior unverified.”

## GPT-6 Luna

For repeated extraction, conversion or classification, define the fields and how to represent missing values. If an empty field differs from ‘not applicable’, give one example. (S2, S13)

**Example** — “Extract version, date and impact from these release notes. Write one row per change. Leave the date blank when absent.”

## Existing threads and earlier versions

### GPT-6.2 Astra

Revisit redundant brevity instructions. Keep the audience, required detail, project conventions and visual references. In one evaluation, 6.2 Astra and Sol omitted fewer known obstacles with the Codex developer prompt. Direct API calls do not include that prompt. Ask for the impact of missing inputs or failed checks when relevant. (S8, S27)

### GPT-6.1 Sol

Keep the named target for existing code or tool workflows. Check its own API settings before importing instructions from the 6.2 guide. (S9, S14)

### GPT-6 Astra

Earlier guidance describes sensitivity to standing instructions and stopping to ask questions. Inspect conflicting rules and name which choices the recipient can make independently. Test this advice on the requested model. (S9, S18)

### GPT-5.6 Sol and Terra

The Codex guide records the removal of both choices for most users on 2026-12-02 and a planned transition starting 2026-12-23. Affected threads move to 6.2 Sol and 6.1 Terra respectively on the next message. Check the actual thread and any exceptions. Verify API availability separately. (S2)

## Delegation

Use delegation when independent or parallel work helps. Keep permissions, review assignments and required model choices intact. (S5)

- For a 6.3 Astra or 6.2 Sol parent, start with the same model and effort where supported. Consider higher effort for deep investigation or lower effort for a quick scan. OpenAI suggests high for an explicitly chosen Luna subagent.
- Local Codex resolves explicit spawn values, then `[agents]` defaults, then the parent's settings. Selecting a model in the first two layers with no effort in either uses the model's default effort. A custom agent file overrides specified fields. A file that sets only the model keeps the previously resolved effort.

## API settings

| Model | Constraints |
|---|---|
| 6.3 Astra | Fixed effort supports low, medium, high, xhigh and max. Fast is supported. Pro and Ultrafast are unsupported. For persistent reasoning in the Responses API beta, omit fixed effort, include the clock tool and set `reasoning.experimental.persistent.deadline` to `24h`. (S7, S10, S16, S29) |
| 6.2 Astra and Sol | Both reject `none`. Check Responses API support for the required tools. (S8, S11, S15) |
| 6.1 Sol | Low, medium (default), high, xhigh and max. (S14) |
| 6.1 Terra and 6 Luna | Both also support none, with medium as the default. Terra needs the Responses API for tools. Luna allows Chat Completions function calls only at none. (S12, S13) |

## Quick checks by task

Debugging needs a counterexample and environment. Visual implementation needs a reference and an interaction to observe. Review needs a comparison base, reporting threshold and write boundary. A long task needs a verifiable end state. Check what `/goal` does on the target client before advising the user. (S1, S6, S7, S19)
