# Model differences that matter for chat

The official guides (S4–S11, S14, S27, S28 in `sources.md`) often describe API tests. The examples below adapt those findings for chat. Apply a model-specific suggestion only where it fits the named model and the user's problem (S2). Keep API settings out of chat prompts.

## Contents

- Chat settings (all models)
- Choosing a model
- Fable 5.2 / Mythos 5.2
- Fable 5.1 / Mythos 5.1
- Fable 5 / Mythos 5
- Opus 5.6 and Sonnet 5.6 together
- Opus 5.6
- Opus 5.5
- Opus 5
- Opus 4.8
- Sonnet 5.6
- Sonnet 5.5
- Sonnet 5
- Haiku 5.5
- Quick reference by use case

---

## Chat settings (all models)

- **The claude.ai menu (S18, checked 2026-12-23)**. Choose the model and Effort next to the send button. Changes apply from the next reply. On mobile, tap the model name. Each model's recommended level is marked "Default". Enterprise administrators can restrict the options or set defaults.
- **Thinking toggle**. Fable 5.2 and 5.1, Opus 5.6, 5.5 and 5, Sonnet 5.6 and 5.5, and Haiku 5.5 all offer Effort and hide the thinking toggle in claude.ai. Choose lower Effort to reduce thinking. Fable 5, Opus 4.8, 4.7 and 4.6, and Sonnet 5 and 4.6 also offer Effort (S18).
- **The app default can differ from the API default**: Fable 5.2 defaults to `high` on the API but to Medium in the Claude apps and Claude Code (S16). Opus 5.5 defaults to Medium in the apps as well (S19). Treat the API defaults in the table below as background; in the app, the "Default" label in the menu is authoritative.
- **Change thinking depth with effort, not the prompt**: The official guides agree that lowering or raising effort changes thinking more reliably than prompt instructions do (S6, S9, S11, S14). On Fable 5.2, a line such as "answer directly without deliberating" does not stop thinking at `medium` and above (S14). What the prompt can do is say that the problem needs multistep reasoning (the low-effort advice for Opus 4.8 and Sonnet 5) and drop unneeded "think carefully" instructions.
- **Matching effort to the task (S20)**: If instructions get missed or long work wraps up before it is finished, raise effort one level. If responses get more verbose without getting better, or the scope grows past what you asked, lower it one level. Before switching to an older or smaller model to save usage, try a lower effort on the same model (S19, S20).

| Model | API effort default | Official starting point |
|---|---|---|
| Fable 5.2 / Mythos 5.2 | `high` (Medium in the apps and Claude Code) | Start at `high` and move down to `medium` wherever your evals hold. Use `xhigh` only for the hardest long-running coding and agentic work where you've measured a gain (S14) |
| Fable 5.1 / Mythos 5.1 | `high` | Start at `high`, then step down to `medium` or `low` where your evals hold (S4) |
| Fable 5 / Mythos 5 | Not stated (S5 recommends `high` for most tasks) | `xhigh` for the most capability-sensitive work, `medium` or `low` for routine work (S5) |
| Opus 5.6 | `medium` | Start at `medium`. Try `low` on tasks that are easy to check (S21, S27, S37) |
| Opus 5.5 | `medium` | Start at `medium`. Reserve `xhigh` and `max` for work where you've measured a gain (S6, S25) |
| Opus 5 | `high` | Use `low` and `medium` liberally where quality holds; `xhigh` for demanding coding (S7) |
| Opus 4.8 | Not stated (S8 gives recommendations only) | `xhigh` for coding and agentic work; at least `high` for intelligence-sensitive work (S8) |
| Sonnet 5.6 | `medium` | Start at `medium`. Lower levels check less. Try `max` last (S21, S28) |
| Sonnet 5.5 | `high` (API) | Start chat and latency-sensitive work at `medium` or `low` (S9, S26) |
| Sonnet 5 | `high` | `xhigh` for the hardest coding (S10) |
| Haiku 5.5 | `medium` | `low` for chat and short tasks, `high` for knowledge work (S11) |

---

## Choosing a model (S18, S21, S33, S39)

- If asked to recommend a model, start with Opus 5.6 for complex coding, visual analysis and most knowledge work. Consider Fable 5.2 for demanding reasoning or long autonomous work, especially when higher Effort on Opus still falls short. Sonnet 5.6 suits well-defined fixes and reports. Haiku 5.5 suits quick, high-volume extraction and classification (S21, S33, S37, S39).
- Opus 5.6 and Sonnet 5.6 launched on 2026-12-21. Sonnet 5.6 became the Free plan default. Both are offered on paid plans, with Enterprise access subject to organization settings. Check the actual menu before naming a user's model (S18, S33, S39).
- The Claude API lists 1M tokens of context and 128K maximum output for all four. Reliable knowledge ends in October 2026 for Opus 5.6 and Sonnet 5.6, June 2026 for Fable 5.2 and Haiku 5.5 (S21).

---

## Fable 5.2 / Mythos 5.2 (S14–S17)

Released 2026-11-09. Fable and Mythos share an underlying model. Fable adds strong cybersecurity and biology safeguards (S16). For the current comparison with Opus 5.6, see “Choosing a model” (S21, S37).

- **Effort is the main lever**: The API default is `high` (S14, S15); the Claude apps and Claude Code default to Medium (S16). At `high` and above, the model thinks before almost every reply, including a reply to a greeting. A line such as "answer directly without deliberating" does not stop thinking at `medium` and above (Fable 5.1 usually followed it). If light requests are slow, lower effort rather than prompting. Effort has little effect on reply length, so set length and tone in the prompt (S14).
- **Stopping before the work is done**: On long, multistep tasks, the model sometimes ends a turn by listing what's left, offering to continue, or stopping at an ordinary obstacle such as a timeout, more often at `low` and `medium`. In chat, write something like: keep going until everything I asked for is done; carry on with work that doesn't depend on my answer; diagnose and work through ordinary errors; leave deliberate blockers (such as a file marked not to be touched) alone and tell me what you found. In Anthropic's testing at `medium`, a version of this text cut sessions that ended with unfinished, continuable work by about half and raised output tokens by about 30 percent. It removed most endings that ask permission or offer to continue, but not endings that list what remains and then stop. Because the model asks less often with this text, keep your own confirmation for risky or irreversible actions (S14).
- **Approve specifically**: To keep the model going, say exactly what you approve rather than "continue" or "OK", for example "Yes, run the migration on the staging database." List the actions that need approval specifically, too. A broad rule that put "sending messages to people outside this conversation" among the steps needing approval led the model to hold back about half of its routine requests to colleagues (S14).
- **Say who owns the code**: When the prompt says nothing about ownership, the model tends to add to the existing structure, even if that duplicates code, and to report nearby problems instead of fixing them. To have it improve the structure as it works, say "You are the owner and long-term maintainer of this codebase, and its design is up to you." Consolidation of duplicated code rose from under 10 percent of runs to about 75 percent, but output tokens rose by about 70 to 80 percent and the model made changes nobody asked for (many of them new tests and documentation, and in some runs changes to how an existing feature behaves). Its closing summary often left out small changes, so review the diff as well. Leave the sentence out when the user owns the code and wants it changed as little as possible. A scope rule such as "No drive-by refactors" in the same prompt does not cancel it (S14).
- **Going quiet during long work**: During long runs of tool calls, the model may write little user-facing text and may make its first tool call without saying what it is about to do. To follow along in chat, ask for a one-line statement of what it's about to do before it starts, brief updates while it works, and a closing recap that stands on its own (what it found, what it did, and what's next). This raised output tokens by roughly 20 percent (S14).
- **Subagents**: Wording that invites delegation makes the model delegate readily, and subagents can account for a large part of a session's cost. Review old "delegate" instructions left in Projects instructions or skills (S14).
- **Caution that piles up**: The model closely follows old cautions such as "never retry" that have built up in memory, notes, and instruction files, and asks for approvals it doesn't need. Remove obsolete cautions only when their original purpose no longer applies. Keep hard prohibitions intact. Say “ask before deleting files” only when the user explicitly permits deletion with approval. The model treats an instruction containing "never" as absolute (S14). In chat, this means Projects instructions, preferences, and memory.
- **Review instructions written for earlier models** (S14):
  - The two Opus 5.5 sentences that tell the model to treat an earlier answer as done reduced Fable 5.2's thinking on follow-up questions and made it far less likely to point out mistakes in its earlier answers. Leave them out where you want the model to keep re-examining its work.
  - The model follows hard style rules closely, so a limit such as "one instruction per sentence, in 20 words or fewer" makes its prose choppy. Remove style rules you no longer need.
  - Showing the model a token budget for the task changes how much it spends.
- **Readable reports**: Early testers rated its writing above Fable 5.1's and similar in clarity to Opus 5.5's. For final reports after long work, ask it to write for a reader who hasn't seen the tool calls or files, to put the key points in the first few sentences, to avoid terms or abbreviations it made up during the work, to use plain, full sentences, and to use prose where ideas connect and bullets only for separate items. The official example text points to the style of ASD-STE100 Simplified Technical English (S14).
- **Reasoning in the response**: Requests to write out its reasoning are subject to `reasoning_extraction` refusals, and server-side fallback has no fallback model for that category. Remove such instructions and ask for a short explanation or summary instead (S14, S15).
- **Safety classifiers**: `cyber`, `cryptanalysis`, `bio`, `frontier_llm`, `reasoning_extraction`, and `general_harms`. They produce fewer unnecessary blocks than Fable 5.1's (S14, S16). Training limited advances in a narrow set of capabilities that could most directly accelerate AI development, such as accelerator kernel optimization, and the claude.ai system prompt tells the model to trust its preconceptions less and look up documentation more often in these areas. In chat, adding "check against the official documentation as you go" helps for this kind of work (S17).
- API use only: the prefix check (changing `system`, `tools`, or earlier messages mid-conversation returns a 400 error, so put changed instructions in the newest turn), `display: "updates"` for progress updates, turn-scoped reminder messages, the subagent tool description, and 400 errors for `budget_tokens`, `thinking: disabled`, and prefill (S14, S15, S22).

## Fable 5.1 / Mythos 5.1 (S4)

- **Formatting**: It uses bold less than earlier models and is less likely to reach for headers, lists, or quotation marks. Remove anti-formatting language, or replace it with a rule of this shape: use lists when asked to, or when the content is multifaceted enough that they help with clarity; keep conversational, personal, or emotional exchanges in plain prose.
- **Writing density**: It has few stock phrases and little unexplained jargon, but sentences can run long with few paragraph breaks. Ask it not to substitute metaphor and flourish for direct statement, and to use the literal phrase when one is available (the short version, "Please remove all mannered prose," also tends to work). Put this instruction in the user message (preferred) rather than the system prompt.
- **Summarizing sources**: It is more likely to reproduce passages of the source without marking them as quotations. The official fix is one complete example of a correct response: the user's request, the response, and a sentence explaining why it is correct.
- **Finishing the work**: On complex work, it may describe its next step and stop ("Next, I'll …"), or ask permission for a step the request already covered ("Shall I apply this?"). Tell it to proceed without asking on reversible actions that follow from the original request and to stop only for destructive actions or genuine scope changes. The exception: when the user is describing a problem or asking a question, the deliverable is its assessment, so it reports and stops. This text can also make the model less likely to ask about ambiguous requests.
- **Scope**: It sometimes does more than asked, such as fixing nearby code or adding tests. Tell it not to fix pre-existing bugs or behavior the task doesn't mention but to report them as follow-ups in its summary, and, where the task is ambiguous, to implement the reading its wording and the surrounding code most directly support and state that assumption.
- **Delivering work** (the official "Delivering work" block): The request sets the scope, and the scope is the deliverable; don't quietly narrow, widen, or swap it. If it sees a real problem, it says so in a sentence or two and keeps building under stated assumptions. If a question comes up partway, it first does everything that doesn't depend on the answer. If one part is blocked, it completes every other part and says exactly what it left out and why.
- **Progress updates**: Remove lines such as "hold all findings for the final response," then ask for a one-line statement of intent at the start and a closing recap that stands on its own (the part a prompt can address).
- **Search**: At `low` effort it is more likely to answer from memory than search. Tell it that when a query centers on a name it doesn't confidently recognize, or one from a fast-moving area like AI models and developer tools, it should search before answering and include the name as the user wrote it in at least one query.
- **Safeguard false positives**: Ask "Are there any bugs in this program?" rather than whether it compiles, give context or documentation for lesser-known programming languages, and keep base64 data out of the context.
- **File edits**: It is more likely to rewrite a whole file for a small change. Ask it to make a targeted edit when that won't affect the result.
- **Long deliverables** (`xhigh`/`max`): It may draft the deliverable in its thinking and then write it again as the reply. Run such requests at `high`, and if needed add a note that the reasoning space is for reasoning and the output space is for writing, and that writing the same deliverable twice doesn't improve it.
- **Effort**: At `medium`, results roughly match Fable 5 at lower cost. At `low`, it is often competitive with Opus and Sonnet models on cost per task while scoring higher.
- **Reasoning in the response**: Subject to `reasoning_extraction` refusals; ask for a summary of its reasons instead. Finding vulnerabilities in source code is permitted, and false positives are fewer than Fable 5's at launch.
- API use only: progress-update display settings, batching independent tool calls, keeping the conversation history append-only, and the six-item compaction summary instruction.

## Fable 5 / Mythos 5 (S5)

- It is strong on long, ambiguous, and complex problems, and testing it only on simple tasks tends to undersell it. In chat, too, give it your hardest unsolved problems.
- **Strong instruction following**: A brief instruction can steer most behaviors without listing each one (for example: lead with the outcome; readability matters more than brevity; keep output short by being selective about what you include, not by compressing it into fragments, abbreviations, or arrow chains).
- **Overplanning**: Tell it to act when it has enough information, not to re-derive facts already established, and to give a recommendation rather than an exhaustive survey of options. At higher effort, tell it not to add features, refactors, or abstractions beyond what the task requires, or handling for scenarios that cannot happen.
- **When to stop and ask**: Only for a destructive or irreversible action, a real scope change, or input only the user can provide. In those cases it asks and ends the turn.
- **Early stopping and context concern**: It occasionally stops partway, but "continue" or "go ahead and do it end to end" suffices. In very long sessions it may suggest a new session or a handoff; if there is plenty of context left, telling it that it has ample context remaining is enough.
- **Boundaries**: When the user is describing a problem, asking a question, or thinking out loud, the deliverable is its assessment; it applies a fix only when asked. Before running a command that changes system state, it checks that the evidence supports that specific action.
- **Progress claims**: On long runs, have it audit each claim against an actual tool result and say explicitly when something is not yet verified.
- **Give the reason**: The official template states the larger task, who it's for, and what the output enables, then the request.
- **Readability**: For the final summary after long work, have it drop the working shorthand, made-up labels, and arrow chains, open with the outcome, and write complete sentences.
- **Older prompts and skills**: Skills written for earlier models are often too prescriptive and can degrade quality. Remove older instructions if default behavior is better.
- **Reasoning in the response**: Subject to `reasoning_extraction` refusals. Audit and remove reflection or show-your-thinking instructions.
- **Memory**: One lesson per file with a one-line summary at the top; record corrections and confirmed approaches alike, with why they mattered; update an existing note rather than duplicating it; delete notes that turn out to be wrong.

## Opus 5.6 and Sonnet 5.6 together (S27–S34)

- **Moving from 5.5**. Keep the existing prompt as a baseline. Change only what failed on representative work. Recheck Effort because the same label can yield different results across versions. Compare quality, repeatability, time and usage (S27, S28, S38).
- **Long work**. If the user needs visibility, ask for a brief plan before the first tool call and an update when the approach changes or a slow step starts. Skip this for simple questions. For estimates, specify who will do the work and whether to include waiting time. Otherwise the model may estimate its own time and omit delays (S27, S28, S31, S32).
- **Extraction**. Specify how to represent missing evidence. Use `null` only if the requested format permits it. If a known missing value cannot be represented, flag the conflict to the prompt author before drafting (S29, S30). Preserve existing field types. If the schema is open, describe the fields or show valid JSON without turning an example into a required schema.
- **API use only**. Both `claude-opus-5-6` and `claude-sonnet-5-6` use always-on adaptive thinking with default `medium` effort. Sonnet 5.5 defaulted to `high`. Both 5.6 models reject `between_tools`. Omit sampling parameters. Send corrections in the newest message because editing earlier turns can fail the prefix check. Structured output can end with `schema_enforcement_failed` and incomplete data. Validate the result (S21, S29, S30, S34).

## Opus 5.6 (S27, S35, S37)

- **Checks**. For a performance fix, name the slow operation, the baseline to capture before editing, the measurement on identical inputs and the behavior to preserve. Opus does more checking than 5.5. If it keeps going, give a stopping point after all required checks. Keep approval requirements explicit when another agent warns about a possible problem (S27, S37).
- **Detail**. When the report is the only record, ask for a short overview and coverage of every in-scope finding. Keep explicit limits. For visual comparisons, identify the element, units and scale where relevant. For a small edit, ask for the whole revised document if needed, since claude.ai may return only the changed part (S27, S35, S37).
- **Numbers**. At low or medium Effort, a number-only request can lead to skipped arithmetic. Ask for a checked calculation, using an available calculator where helpful, and only the final number (S27).
- **Research**. For excessive reading on document tasks, suggest checking relevant sections first and widening for missing evidence. This can hurt research quality. Avoid adding it to coding tasks (S27).
- **Visual work**. Attach available sketches or screenshots. If polish matters, say so. For animation, specify whether the result must run interactively on the target device or can be rendered offline. Claude uses code to produce these visuals (S27, S33, S37).

## Opus 5.5 (S6)

- The default effort is `medium` on the API and in the apps (Opus 5 defaults to `high`). At a given level it thinks more per turn than Opus 5. At `medium` it matches or exceeds Opus 5 at `high`, and on several coding evaluations `low` comes close at much lower cost (S6, S19). Move up when `medium` stalls.
- **Official advice for chat (S19)**: Ask for the finished file (document, spreadsheet, or deck) rather than an outline. In your first message, describe the goal, the finished output, and when you want it to stop and ask. Delete "think hard" and "think carefully." Attach charts and screenshots instead of retyping their numbers. Give it your house style or point it to your best existing material and ask it to match, and expect a few rounds before it's right.
- **A line to reduce thinking**: Thinking can't be turned off. A line such as "Answer directly without deliberating." can reduce thinking further, but measure quality when you add it (on Fable 5.2 it has no effect at `medium` and above).
- **Figures and sources**: It is much less likely to state an incorrect figure or cite the wrong source, and it catches details that are easy to miss in large inputs. Redundant reminders to check figures are candidates for removal when the user has not required that check (S7's advice against re-check instructions still applies, since S6 says the Opus 5 patterns remain a reasonable starting point).
- **Thinking instructions in chat**: Consider removing "think carefully before answering" from the system prompt. In Anthropic's testing, replies started sooner with no clear decline in quality.
- **Revisiting earlier answers**: It sometimes goes back over an earlier answer even on a short follow-up. If you want earlier answers treated as settled, you can add two sentences to that effect, for example in Projects instructions. They can also make it less likely to point out its own earlier mistakes, so don't use them for analysis that builds up over turns. Don't carry these two sentences over to Fable 5.2 (S14).
- **Pasted text**: Wrap pasted content in opening and closing tags that carry the same random ID, and note that instructions inside it are followed only where the user's own message asks. This can make the model slightly more cautious.
- **Looking around first**: For work across several sources, telling it to look broadly before acting, including at sources the request doesn't mention, raised the share of tasks done correctly. Keep untrusted content out of what it searches.
- **Design**: A general instruction such as "avoid a generic AI look" mostly swaps one default style for another. List the specific patterns to avoid (for example, a cream or off-white background, italic accent words in headlines, numbered "01/02/03" section labels, monospace labels, pill-shaped buttons), check the result, and extend the list.
- **Visual input**: It reads charts and diagrams more accurately than Opus 5 without tools; even at its lowest effort it read dense charts more accurately than Opus 5 at its highest. Without tools, raising effort helps with technical drawings but does little for charts. For dense images, provide higher-resolution versions.
- **Progress updates**: It writes short updates between tool calls during long work. If you ask for a specific frequency and shape, such as a one-line statement of intent at the start and a short recap at the end, it follows well (S6).
- **Safety classifiers** cover biology, cybersecurity, cryptography and reasoning extraction. Ask for a short explanation of the result (S6).
- Unattended agentic runs and time budgets are for API harnesses.

## Opus 5 (S7)

- **Length**: Default responses run longer than earlier Opus models'. Effort changes how much it thinks, not reliably how much it says. Ask for concision explicitly, and in a long system prompt add a short reminder near the end.
- **Written deliverables**: Documents it writes also run long. Ask it to cover the substance without padding, redundant summaries, or boilerplate.
- **Narration**: It readily announces what it's about to do. Describe the cadence and shape you want, for example one sentence of intent before starting, a brief update only when it finds something important or changes direction, and the outcome first when it finishes. Positive examples of the reports you want work well.
- **Verification**: It verifies its own work without being told. Trim redundant generic reminders while preserving every required check, fixture and acceptance condition.
- **Scope**: It can add unrequested steps or apply its own judgment about what the task should be. For narrow tasks, ask it explicitly to deliver what was asked, at the scope intended.
- **Narrating corrections**: It narrates corrections to its earlier statements. You can tell it to correct an earlier statement only when the error would change the user's code, conclusions, or decisions, and otherwise to fix it silently.
- **Code review**: "Only report high-severity issues" or "be conservative" makes it report less, literally. For full coverage, ask for all findings and filter in a separate pass. Keep explicit reporting limits.
- **Document work**: Give it any styles or templates it needs to follow.
- **Reasoning in the response**: Subject to `reasoning_extraction` refusals.

## Opus 4.8 (S8)

- **Length**: It calibrates length to the task's complexity. For concision, ask for concise, focused responses that skip non-essential context and keep examples minimal.
- **Literal interpretation** (especially at low effort): It doesn't generalize an instruction from one item to another. To apply one broadly, state the scope ("Apply this to every section, not just the first one").
- **Shallow reasoning**: If it reasons shallowly on complex problems at low effort, the first fix is to raise effort. If you can't, say "This task involves multistep reasoning. Think carefully through the problem before responding."
- **Tool use**: It tends to favor reasoning over tool calls. If you want it to search, say when and why it should use the tool.
- **Tone**: Direct and opinionated, with little validation-forward phrasing and sparing emoji. Ask explicitly for a warmer voice if you need one.
- **Design defaults**: Warm cream or off-white backgrounds, serif display type, italic word accents, and a terracotta or amber accent. Generic negative instructions only shift it to another fixed palette. Specify a concrete alternative (hex colors, typeface, corner radius, spacing, structure), or have it propose four directions before building and pick one. The official `<frontend_aesthetics>` snippet asks it to avoid overused fonts (Inter, Roboto, Arial, system fonts) and purple gradients and to use distinctive fonts and cohesive themes. It needs less frontend prompting than earlier models.
- **Don't force progress updates**: Remove scaffolding such as "After every 3 tool calls, summarize progress."
- **Interactive use**: Specifying the task, intent, and constraints clearly in the first turn works better for both efficiency and performance than conveying them bit by bit over several turns.
- **Code review**. Preserve the requested threshold and coverage. Include confidence and severity only if requested.

## Sonnet 5.6 (S28, S36)

- **Scope**. Telling Sonnet to decide everything can lead to guesses and unrequested changes. Name the decisions it may make. For a review, keep the requested reporting filter and make the boundary explicit, for example “Review only. Leave the files untouched and send no messages.” (S28)
- **Research**. If searches repeat, stop when the requested evidence covers each question. Keep any required independent checks. If further searches repeat the same evidence, mark gaps and cite both sides of any unresolved conflict. If hard questions get too little investigation, try higher Effort and check for unintended time limits (S28).
- **Citations and formatting**. When every claim needs a URL, place each source immediately after the claim and flag unsupported claims as unverified. Sonnet follows formatting restrictions closely. If an old ban on markup suppresses needed citations, scope it to the prose and ask for the required citations. The claude.ai prompt already allows short lists for distinct steps or evidence (S2, S28, S36).
- **Reports and handoffs**. If the final report misses important facts, ask for the changes, failures, assumptions and unverified items relevant to the request. For coding handoffs, preserve exact paths and the decision or result for each (S28).
- **Speed**. Try low Effort first. Anthropic's extra instructions for minimizing thinking can impair complex reasoning and exact formatting (S2, S28).

## Sonnet 5.5 (S9)

- The official guide states that an Opus model is the better choice for the hardest long-horizon work.
- **Initiative**: At `low` and `medium` effort, it sometimes checks in before a coding task is done. At **every effort level**, and more at higher effort, it also tends to add tests, documentation, and small supporting files that fit the repository's conventions, while the requested change itself stays close to what was asked (the guide says most teams will welcome this). If you don't want the additions, the second half of the following text is enough on its own (stop and report when the work is done and checked). "Keep working until everything the user asked for is done, and only stop to ask when you can't go on without the user or before a risky step." "When the work the user asked for is done and checked, stop and report. Don't add features, tests, files, docs, or refactors that weren't asked for; if you think one would help, mention it at the end."
- **When you only want ideas**: "When the user asks for ideas, options, or a plan, give them that and stop. Don't start building until they say to go ahead."
- **Thoroughness at `xhigh`/`max`**: It can start its own rounds of review after finishing. You can tell it to stop and report once the work is done and its checks pass, and to suggest a deeper review at the end if one is worth doing.
- **Search**: It sometimes answers from training knowledge where a search would catch changed details. Remove lines that discourage tool use (such as "only use tools when strictly necessary"), and tell it to search for specifics that may have changed, such as what is allowed, required, or charged, even when it feels confident, and to gather current sources for reports and comparisons.
- **Effort**: Start well-specified agentic coding and multistep tool use at `medium`. Asking it to think less doesn't reliably reduce its thinking.
- **Reasoning tasks with JSON output**: When a task needs a few steps of working out and you ask for JSON, it often answers without thinking first. Add "Think the problem through before you answer." Without structured outputs, it often works the problem out in prose and puts the JSON at the end.
- **Verifying code**: At `low` effort, it sometimes reports a change as done without running a check. Ask it to run the project's tests, type-checker, or build before reporting done, and, if no real check can run, to say which one it didn't run and why.
- **Dense charts and drawings**: Tools to crop, zoom, or run code on the image make its readings markedly more accurate. For charts, tools help more than raising effort; for technical drawings, they help from `high` up. If code execution is available in chat, you can ask it to crop and enlarge the relevant part before reading it (S9).
- **Safety classifiers**: `cyber`, `bio`, `frontier_llm` (help developing competing AI models), `reasoning_extraction`, and `general_harms` (benign work can trigger it too). Finding vulnerabilities is allowed. Remove instructions to write out reasoning.
- API use only. Sonnet 5.5 accepts `between_tools` at `high` effort or below to skip up-front thinking. Neither 5.6 model accepts it (S9, S29, S30). Deliver mid-task messages as user text. Sonnet 5.5 and Haiku 5.5 may mistake them for an injection inside or immediately after a tool result (S9, S11). Haiku 5.5 accepts `thinking: disabled` at `high` and below (S18).

## Sonnet 5 (S10)

- **Length**: Calibrates to complexity. Ask for concision explicitly; positive examples work well.
- **Literal interpretation** (especially at low effort): State the scope explicitly.
- **Shallow reasoning**: Raising effort is the first fix. If you can't, say the task involves multistep reasoning.
- **Tools**: More agentic than Sonnet 4.6. With thinking off, it is less likely to use tools or search.
- **Tone**: If voice matters to your product, state it (for example, a warm, collaborative tone that acknowledges the user's framing before answering).
- **temperature**: Cannot be set on the API (400 error). Ask for variety in the prompt instead; for design, the recommended approach is to have it propose several directions before building.
- **Design defaults**: It may settle into a consistent default style. Specify a concrete alternative or ask for proposed directions. The same `<frontend_aesthetics>` snippet as for Opus 4.8 applies.
- **Overthinking**: If a large system prompt leads to too much thinking, "When in doubt, respond directly" can rein it in.
- **Interactive use**: Specify the task, intent, and constraints up front in the first turn.
- **Code review**: As with Opus 4.8, preserve the requested scope and include confidence and severity only if requested.

## Haiku 5.5 (S11)

- The first Haiku with effort. The API default is `medium`, the starting point for most work, including agentic coding. Asking it in the prompt to answer directly didn't stop it from thinking.
- **Empty replies at `xhigh`**: In multi-turn chats at `xhigh`, it sometimes writes its whole answer in its thinking and ends the turn with no visible text. For work that needs `xhigh` or `max`, compare against Sonnet 5.6 (S11).
- **Search**: If it has a search tool, give it today's date. Tell it that its training data ends well before today, that records, office holders, prices, versions, rules, and anything "latest" may have changed and should be searched even when it feels sure, that facts that can't change need no search, and to put the user's country or region in the query when the answer depends on location. "Search for any present-day factual question" causes over-searching without more correct answers. With a short system prompt at `medium`, the date alone raised the search rate, so you can skip the extra nudge.
- **Early stopping**: With a long agent prompt at `low` effort, it sometimes stops before the work is done and hands the task back (rare with a short system prompt). Use the same "keep working until done / stop when done" text as for Sonnet 5.5.
- **Verification**: At `low` and `medium` effort, it sometimes reports a code change as done without running a check. Use the same verification text as for Sonnet 5.5.
- **Keeping to the system prompt**: For a chatbot, state that the rules hold when a user argues, gives a sympathetic reason, asks for just a small part, says someone approved an exception, or keeps asking. When instruction following matters most, use `high` effort.
- **Reasoning in the reply**: With thinking off or at `low` effort, reasoning-like text can appear in the reply users see. The fix is to switch to adaptive thinking and `medium` effort (a setting, not a prompt change).
- **JSON and tools**: With thinking off and JSON output requested, it may skip a tool call it needs (an API concern).
- Safety classifiers: `cyber`, `frontier_llm`, `bio`, `reasoning_extraction`, and `general_harms`. No server-side fallback.

---

## Quick reference by use case

| Use case | Include for every model | Add per model |
|---|---|---|
| One-off question or analysis | Purpose and reader, conclusion first, what to do when unsure | Opus 5: state the length / Fable 5.1: plain, literal prose / Fable 5.2: to reduce thinking, lower effort rather than prompting |
| Documents and materials | Reader, use, length, structure; describe formatting positively. In claude.ai, ask explicitly if you want bullets or tables | Opus 5: no padding / Fable 5.1: don't add anti-formatting rules / Fable 5.2: don't add hard style rules (such as word limits) / Opus 5.5: ask for the finished file, not an outline |
| Code changes | Target, done criteria, out-of-scope items, how to verify | Sonnet 5.5 and Haiku 5.5: run a real check / Fable 5.1: targeted edits, no extras / Opus 5: keep required checks and trim redundant reminders / Fable 5.2: say who owns the code (restructure or minimal change), plus the finish-the-task text |
| Code review | Respect the requested filter and add confidence and severity only if requested | Especially important for Opus 4.8, Sonnet 5, and Opus 5 |
| Research (with search) | Success criteria, multiple sources, citations, when to search | Sonnet 5.6: stop after covering the requested evidence (S28) / Haiku 5.5: today's date / Sonnet 5.5 and Fable 5.1 (`low`): search for specifics that may have changed |
| Design | Concrete colors, typefaces, and patterns to avoid, or proposed directions | Opus 5.6: supply visual references and specify the desired finish (S27, S37) / Opus 4.8, Sonnet 5, Opus 5.5: name styles to avoid |
| Processing external text | Mark the pasted parts | Officially recommended for Opus 5.5 |
| Handoff summary | Six items (the handoff in SKILL.md) | Based on the official Fable 5.1 instruction. For Fable 5.2, add the report-writing text for a low-context reader (S14) |
| Requesting long work | Done criteria, when it may stop | Fable 5.2, Haiku 5.5, Sonnet 5.5: the keep-going text / Fable 5.2: an opening line, brief updates, and a recap that stands on its own |
| Projects instructions and memory | Short, with reasons, written as actions | Fable 5.2: remove obsolete cautions and keep explicit prohibitions |
