# Primary sources and how conflicts were resolved

## Retrieval history

- **2026-10-23**: first version. S1–S13 were read in their Japanese editions.
- **2026-12-03**: S1, S2 and S4–S11 refetched in English and checked against the existing text; S14–S24 added. Read in full: S14, S18, and S1, S2, S4–S11 (as a check of the existing text). Read in part: S15 (specs, behavior differences, refusals, pricing, availability), S17 and S24 (product information, tone and formatting, knowledge cutoff), S22 (migrating from Fable 5.1 and Opus 5.5, and the prefill and sampling rows). S16, S19, S20 and S23: the relevant paragraphs in the first half of the body text. K1 and K2: the first screen only. S3: refetched to check the title and changes.
- **2026-12-13**: S14, S21, S6, S9 and S11 refetched in English. All section headings checked; read in full: the "Finish the whole task" section of S14, "Prompts written for thinking disabled" and "User-facing progress updates" in S6, "Mid-turn user messages" and "Tools for complex visual inputs" in S9, "Mid-turn user messages" in S11. S25 and S26: "Behavior differences" only. S18 read in full. The API release notes for 2026-12-03 to 12-11 contain no model or prompting changes, and there is no new model. S17 and S22 were fetched but not rechecked. S12, S13, S15, S16, S19, S20, S23, S24, K1 and K2 were not refetched.
- **2026-12-13 (English rewrite)**: the skill was rewritten in English from the English editions of all sources listed below. The Japanese text of 2026-12-13 is kept in `docs/` of the repository.

## Sources

| ID | Source | URL | What it contributes |
|---|---|---|---|
| S1 | Prompt engineering overview | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/overview | Prerequisites (success criteria, ways to test, a first draft); problems better solved outside the prompt |
| S2 | Prompting best practices | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices | Shared principles: clarity, reasons, examples, XML, long context, formatting, tools, thinking, agents, migration |
| S3 | Best practices for prompt engineering (blog, 2025-11-10) | https://claude.com/resources/articles/best-practices-for-prompt-engineering | Core techniques from a chat perspective, choosing techniques, troubleshooting, the warning against overdoing it |
| S4 | Prompting Claude Fable 5.1 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-1 | Sparse formatting, dense prose, reproducing sources, finishing work, scope, search, the six-item summary |
| S5 | Prompting Claude Fable 5 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5 | Strong instruction following, boundaries, auditing progress claims, giving reasons, readability, memory |
| S6 | Prompting Claude Opus 5.5 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5 | Default effort medium, removing deliberation instructions, marking pasted text, exploring context, design |
| S7 | Prompting Claude Opus 5 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5 | Verbosity, document length, over-verification, scope, narrating self-corrections |
| S8 | Prompting Claude Opus 4.8 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-4-8 | Literal reading, tool use, design defaults, specifying up front, code review |
| S9 | Prompting Claude Sonnet 5.5 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-5 | Initiative and scope, plan-only requests, search, reasoning with JSON output, verifying code |
| S10 | Prompting Claude Sonnet 5 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5 | Literal reading, no `temperature`, design, code review |
| S11 | Prompting Claude Haiku 5.5 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-haiku-5-5 | Dates and search, early stopping, verification, keeping to the system prompt |
| S12 | Effective context engineering for AI agents (published 2025-09-29, updated 2026-10-18) | https://www.anthropic.com/research/effective-context-engineering-for-ai-agents | Smallest high-signal token set, the right altitude, canonical examples, just-in-time context, compaction, notes, subagents |
| S13 | Memory & context management cookbook (published 2025-05-22) | https://platform.claude.com/cookbook/tool-use-memory-cookbook | What to store in memory and what not to, memory poisoning, context editing |
| S14 | Prompting Claude Fable 5.2 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-2 | Calibrating effort, stopping early, approvals, code ownership, progress during long turns, subagents, piled-up caution, prompts written for earlier models, readable reports, refusals |
| S15 | What's new in Claude Fable 5.2 | https://platform.claude.com/docs/en/models/fable-5-2/whats-new-fable-5-2 | Specs (1M context, 128k output, always-on thinking), behavior differences, refusals and fallback, pricing, availability |
| S16 | Introducing Claude Fable 5.2 and Claude Mythos 5.2 (2026-11-09) | https://www.anthropic.com/claude-fable-and-mythos-5-2 | Release date, how Fable and Mythos relate, default effort medium in the Claude apps and Claude Code, which model to start with (Opus 5.5) |
| S17 | Claude Fable 5.2 system prompts (claude.ai, 2026-11-09 version) | https://platform.claude.com/docs/en/release-notes/system-prompts/claude-fable-5-2 | Tone, formatting, questions and knowledge cutoff instructions claude.ai gives by default |
| S18 | Change the model, effort, and thinking settings (help article) | https://support.claude.com/en/articles/8664678-change-the-model-effort-and-thinking-settings | Which models offer Effort on claude.ai, models where thinking cannot be turned off, changing settings mid-chat |
| S19 | Using Claude Opus 5.5 as your daily driver for knowledge work (Claude blog) | https://claude.com/resources/articles/using-claude-opus-5-5-as-your-daily-driver-for-knowledge-work | Choosing a model; changing chat habits (ask for the finished file, describe the end result first, drop deliberation instructions, attach images, name styles to avoid) |
| S20 | How to select the right effort setting in Claude (Claude Academy) | https://academy.claude.com/tutorials/how-to-select-the-right-effort-setting-for-claude-cowork-and-chat | What effort means, signs to raise or lower it, adjusting effort before changing models |
| S21 | Models overview | https://platform.claude.com/docs/en/models/overview | Current models, API IDs, default effort, knowledge cutoff (June 2026) |
| S22 | Claude Fable 5.2 and Claude Mythos 5.2 migration guide | https://platform.claude.com/docs/en/models/fable-5-2/migration-guide | Migrating from Fable 5.1 and Opus 5.5: prefill returns 400, omit `temperature` and similar, differences in default effort |
| S23 | The components of agent memory (Anthropic Engineering, 2026-11-06) | https://www.anthropic.com/research/components-of-agent-memory | What good memory contains (rules with reasons, pitfalls), how each model generation uses memory |
| S24 | Claude Opus 5.5 system prompts (claude.ai, 2026-11-09 version) | https://platform.claude.com/docs/en/release-notes/system-prompts/claude-opus-5-5 | Confirms the same formatting default as S17 (reports and documents in prose without bullets) |
| S25 | What's new in Claude Opus 5.5 | https://platform.claude.com/docs/en/models/opus-5-5/whats-new-opus-5-5 | Behavior differences from Opus 5: default effort, more thinking, `cryptanalysis` refusals, reading charts |
| S26 | What's new in Claude Sonnet 5.5 | https://platform.claude.com/docs/en/models/sonnet-5-5/whats-new-sonnet-5-5 | Behavior differences from Sonnet 5: recalibrated effort, `between_tools`, refusal categories |

### Community sources (for reference only)

Where these disagree with a primary source, the primary source wins. No numbers or example wording are taken from them.

| ID | Source | URL | Use |
|---|---|---|---|
| K1 | Fable 5.2 Best Practices: Tell It the Codebase Is Yours (claudefa.st) | https://claudefa.st/blog/guide/development/fable-5-2-best-practices | Maps each section of S14 to Claude Code settings. Its numbers and ownership wording differ from the current S14 (C8). |
| K2 | How to Prompt Claude Fable 5.2 (promptessor) | https://promptessor.com/blog/claude-fable-5-2-prompting-guide | A summary of S14 with templates. No new facts. |

Notes: S3 is dated 2025-11-10 and is older than S2, which is updated continuously. As of 2026-12-03 its title had changed to "Best practices for prompt engineering for 2026", with one added sentence saying that with the Claude 5 generation prompting moves closer to context engineering (less scaffolding, more care in choosing content). The body still assumes Claude 4.x (prefill, manual chain of thought, XML tags described as "less necessary than before"), so the resolutions of C1–C4 and C7 stand. S13 contains old code examples that assume Sonnet 4.6 and `budget_tokens`. In the 2026-12-03 check, the only conflict between S4–S11 and the existing text was the condition for Sonnet 5.5's unrequested additions (old: at high effort; current: at any effort). None of S4–S11 mentions Fable 5.2.

## Conflicts between sources and how this skill resolves them

| ID | Conflict | Adopted | Why |
|---|---|---|---|
| C1 | S3 lists XML tags among techniques that are "less necessary than before". S2 recommends XML tags for mixed content. S12 says formatting matters less than it used to. | Use tags only when different kinds of content are mixed or boundaries matter; otherwise headings and paragraphs. | All three agree tags help with mixed content; they differ only on the default. |
| C2 | S3 presents prefill (setting the start of the assistant's reply) as an advanced technique. S2 states that prefill is unsupported on the API from Claude 4.6 on (400). | Don't use prefill. Ask for the opening explicitly (S3 itself gives this as the chat alternative). | S2 is newer, and chat never supported prefill. |
| C3 | S2 recommends three to five examples. S3 recommends starting with one and adding more if needed. | Start with one; if results vary, use up to five varied examples. | Satisfies both and saves tokens (consistent with S12). |
| C4 | S3 teaches manual chain of thought ("think step by step", reasoning in tags). S2, S4–S7 and S9 say that models with always-on thinking should be left to think, and that writing out reasoning invites `reasoning_extraction` refusals. | Don't ask for written-out reasoning. A short statement of reasons or a summary of what was done is fine. | Newer primary sources win, and refusals are a real cost. |
| C5 | S2's general advice is to ask for a self-check at the end. S7 says to remove verification instructions on Opus 5. | By default, state the definition of done. Don't add self-check instructions for Opus 5. For code changes on Sonnet 5.5 and Haiku 5.5, ask explicitly for the checks to be run. | Model-specific measurements win (S2 itself notes that model-named advice was measured on that model). |
| C6 | S13's code uses `thinking: {"type": "enabled", "budget_tokens": ...}`. S2 states that `budget_tokens` returns 400 from Claude 4.7 on. | Take only the memory principles (what to store, what not to, injection risk); don't use its API settings. | S13 assumes older models. |
| C7 | S3 recommends role prompting with restraint (narrow roles reduce usefulness). S2 treats a role in the system prompt as effective. | Use a one-sentence role only when it suffices; prefer stating the perspective and evaluation criteria. | Both agree a one-sentence role helps and more is unnecessary. |
| C8 | K1 says the ownership sentence led to consolidating duplicates in "about half" of runs with about 1.5× output tokens, and "about a third" when combined with "no drive-by refactoring". The current S14 says about 75%, 70–80% more output, and "more than half", with different wording. | S14's numbers and wording. | The primary source was most likely revised; the community article copies it at the time of writing. |
| C9 | S6 gives two sentences for Opus 5.5 chat that treat earlier answers as final. S14 reports that the same sentences made Fable 5.2 flag far fewer of its own mistakes. | Use them only on Opus 5.5, and only where analysis does not build up over turns. Don't carry them to Fable 5.2. | Model-named advice was measured on that model (S2). |
| C10 | S6 says "answer directly without deliberating" can reduce thinking on Opus 5.5. S14 and S15 say such lines don't work on Fable 5.2 at medium effort and above. | For Fable 5.2, recommend lowering Effort and leave the line out. | Same as C9. |
| C11 | Default effort for Fable 5.2: high on the API (S14, S15, S21); medium in the Claude apps and Claude Code (S16). | Say whether you mean the API or the apps. In the apps, trust the "Default" label in the menu (S18). | Both are primary sources; they describe different products. |
| C12 | S17 (the claude.ai system prompt) lists "encourage step-by-step reasoning" as an example of prompting advice. S4–S7, S9 and S14 say written-out reasoning can be refused. | "Think it through" is fine; instructions to write the reasoning into the reply are not. | The first is about how to think, the second about putting reasoning in the reply, so they are compatible. |

## Keeping this current

The model pages change often. When the current page disagrees with this skill, the page wins; update `models.md`. The index is https://platform.claude.com/llms.txt (rechecked 2026-12-13; it lists the per-model prompting pages, What's new pages and migration guides). Append `.md` to any page URL to get Markdown. Check claude.ai UI facts in the support.claude.com help articles, and the apps' default behavior in release-notes/system-prompts.
