# Shared principles and checklist

Source IDs refer to `sources.md` (S1–S24). Everything here is summarized, not copied from the sources. When you need an official sample prompt, open the linked page and use it from there.

## Contents

1. First: is this a prompting problem?
2. Clarity and specificity
3. Reasons and context
4. Examples (few-shot)
5. Structure (XML tags and headings)
6. Long inputs
7. Output format and length
8. Acting vs. suggesting, scope, and autonomy
9. Thinking and reasoning
10. Accuracy, uncertainty, and search
11. Context and memory (context engineering)
12. Safety: pasted text and injection
13. Avoiding overcorrection
14. Checklist (diagnostic)

---

## 1. First: is this a prompting problem?

- The official starting point is three things: a clear definition of success, some way to test against it, and a first draft to improve (S1). In chat, the equivalent is stating up front what a successful reply looks like.
- Not every problem is best fixed in the prompt. Latency and cost are sometimes easier to improve by choosing a different model (S1). In chat, "a lighter model is enough for this" can be part of the optimization. The official chat advice puts effort first, though: before switching to an older or smaller model, try lowering effort on the current one, and if a result falls short, try higher effort before moving up a model (S19, S20).
- Effort largely sets how much Claude thinks, how fast it answers, and how thorough it is. On claude.ai you choose it from the model menu next to the send button (S18). Picking an effort level is more reliable than writing "think hard" or "don't overthink" into the prompt (S6, S14).
- The claude.ai system prompt already tells Claude to use minimal formatting and to write reports, documents, and explanations as prose without bullet points (confirmed in the Fable 5.2 version, S17, and the Opus 5.5 version, S24). It also sets a warm, concise tone, at most one question per reply, and a knowledge cutoff of June 2026, with a pointer to web search for anything newer (confirmed in both S17 and S24; versions for other models not checked). A prompt doesn't need to repeat any of this. Conversely, if you want bullets, tables, or headings, ask for them explicitly, or you'll get prose.

## 2. Clarity and specificity

- Claude responds well to clear, explicit instructions. If you want more than the bare minimum, ask for it explicitly rather than hoping Claude infers it (S2, S3).
- Key test: if a colleague with little context on the task would be confused by your prompt, Claude will be too (S2).
- Being specific means stating constraints (length, format, deadline), the audience and goal, the output structure, and any requirements or restrictions (S3).
- When order or completeness matters, give the steps as a numbered or bulleted list (S2).
- Open with an action verb and get straight to the request without a preamble (S3).

## 3. Reasons and context

- Explaining why an instruction matters gives Claude a better picture of your goal and gets more targeted results; Claude can generalize from the explanation (S2). For example, instead of only banning something, say why: "this will be read aloud by a text-to-speech engine, which can't pronounce ellipses."
- Give the reason, not only the request. The official pattern adds the larger task, who it's for, and what the output will let them do (S5).
- Context worth giving: the purpose and audience of the output, why each constraint exists, how the output will be used, and what problem you're trying to solve (S3).

## 4. Examples (few-shot)

- Examples are one of the most reliable ways to steer format, tone, and structure. Make them relevant, diverse, and clearly marked (`<example>` / `<examples>`) (S2).
- How many: S2 recommends 3–5; S3 recommends starting with one and adding more only if the output still doesn't match. This skill's choice: start with one, and if results are inconsistent, add diverse examples up to five (`sources.md` conflict C3).
- Newer models pay close attention to the details of examples, so keep patterns you don't want out of them (S3).
- Rather than a long list of edge-case rules, pick a small set of diverse, canonical examples (S12).
- A worked example laid out as problem, method, and answer shapes how Claude thinks through similar problems, not only what it outputs (S2).

## 5. Structure (XML tags and headings)

- When a prompt mixes instructions, context, examples, and variable input, wrapping each kind in its own XML tag reduces misreading. Use consistent tag names and nest tags where the content has a natural hierarchy (S2).
- Current models understand structure well without tags; for most uses, clear headings, whitespace, and explicit wording work just as well (S3). The exact formatting of prompts is becoming less important as models improve (S12).
- This skill's choice: use tags only when different kinds of content are mixed or the boundaries matter. Otherwise use headings or paragraphs (conflict C1).

## 6. Long inputs

- For material around 20k tokens or more, put the documents **above** the question, instructions, and examples. Putting the query at the end can improve quality by up to 30% in tests, especially with complex, multi-document input (S2).
- For multiple documents, wrap each in `<document>` with metadata subtags such as `<source>` and `<document_content>` (S2).
- For long-document tasks, ask Claude to quote the relevant passages first and then do the task; this keeps it focused on what matters (S2).
- Put the most important details at the beginning or the end (S3).

## 7. Output format and length

- Say what to do rather than what not to do (S2, S3).
- XML format indicators also work: ask Claude to write a given part inside a named tag (S2).
- The formatting of your prompt influences the formatting of the reply. To get less Markdown, use less Markdown in the prompt (S2, S3).
- For specific formatting preferences, spell them out in detail (S2). Fable 5.1, however, already formats sparingly, so remove anti-formatting blocks for it or replace them with a short rule that says when formatting is appropriate (S4).
- If you want math in plain text, say explicitly not to use LaTeX (S2).
- Newer models follow style rules closely. On Fable 5.2, a hard limit like "one instruction per sentence, 20 words or fewer" made the prose choppy. Keep only the style rules you need (S14).
- To skip a preamble or control how a reply opens, ask for it directly instead of relying on prefill. If a reply was cut off, paste its last part and ask Claude to continue from there (S2).
- To get shorter replies, positive examples of the concision you want work better than "don't" instructions (S8, S10).
- Lead with the conclusion. Make it shorter by dropping details that don't change what the reader would do next, not by compressing the writing into fragments, abbreviations, arrow chains, or jargon (S5).

## 8. Acting vs. suggesting, scope, and autonomy

- "Can you suggest some changes?" can get you suggestions only, even if you wanted the changes made. If you want changes, say "change it" (S2, S3).
- If you only want ideas or a plan, say to give them and stop, and not to build anything until you say go (S9).
- When the user is describing a problem, asking a question, or thinking out loud, the deliverable is an assessment; fixes wait until asked for (S5, S4).
- Scope: deliver what was asked, at the scope intended. Make routine judgment calls yourself and check in only when different readings would lead to materially different work. If the request has a real problem, say so briefly and continue as asked (S7, S4).
- Other things noticed along the way (cleanup, documentation, unrelated bugs) are suggestions to make at the end, not changes to make (S4, S9).
- Confirm before actions that are hard to reverse, affect shared systems, or could be destructive (S2; the sample prompt was written for Opus 4.6, so this skill applying it to other models is an inference).
- Make approval rules name specific actions. A broad rule (for example, "messages to anyone outside this conversation need approval") also holds back routine communication. When you give approval, say what you're approving instead of just "continue" (S14).
- Claude treats an instruction containing "never" as absolute. If you want Claude to keep responsibility for an action, scope it, as in "ask before deleting files" (S14).
- If you want a finished deliverable, ask for the finished thing (the document, spreadsheet, or deck itself, not an outline). In the first message, describe the goal, what the finished output looks like, and when Claude should stop and ask (S19).
- In coding work, saying who owns the code changes behavior (measured on Fable 5.2). If you want structural improvements, say the code is Claude's own; if you want minimal changes, leave that sentence out (S14).

## 9. Thinking and reasoning

- On Fable 5.2, Mythos 5.2, Fable 5.1, Mythos 5.1, Fable 5, Mythos 5, and Opus 5.5, thinking is always on, and its depth depends on effort and on how complex the query is (S2). Fable 5.2 thinks before almost every reply at `high` and above (S2, S14). On claude.ai, Haiku 5.5, Sonnet 5.5, and Opus 5 can't turn thinking off either (S18).
- A general instruction such as "think thoroughly" often produces better reasoning than a hand-written step-by-step plan (S2).
- Manual chain of thought (asking Claude to write out its reasoning in tags) is a fallback for when thinking is off (S2). On Fable 5.2, Fable 5.1, Fable 5, Opus 5.5, Opus 5, and Sonnet 5.5, rely on thinking and don't ask for the reasoning to be written out; such requests can be declined under `reasoning_extraction` (model pages S4–S7, S9, S14; current S2 names no models and points to the refusals page). You can still ask for a short explanation of the answer or a summary of what was done.
- For Opus 5.5, consider removing "think carefully before answering" from chat system prompts; in testing, replies started sooner with no clear drop in quality (S6).
- Telling Claude to pick an approach and not revisit it unless new information contradicts it helps against overthinking (S2; measured on Opus 4.6). On Fable 5.2, prompt lines asking it to think less don't work at `medium` and above; lower the effort instead (S2, S14).
- Asking Claude to check its work against criteria before finishing generally helps (S2). Opus 5 verifies without prompting, so trim only redundant reminders and preserve required verification (S2, S7).
- When a task needs a few steps of reasoning but you want only JSON back, adding "think the problem through before you answer" improves accuracy on Sonnet 5.5 (S9).

## 10. Accuracy, uncertainty, and search

- Explicitly allowing Claude to say it doesn't know, rather than guess, reduces hallucinations (S3).
- For research, define what a successful answer looks like and ask Claude to verify information across multiple sources (S2).
- For complex research, a structured approach helps: competing hypotheses, tracked confidence levels, and regular self-critique (S2).
- Recognizing a name is not the same as knowing its current state. For fast-moving areas, have Claude search the name as the user wrote it (S4). The reliable knowledge cutoff of the four current models is June 2026 (S21). For events, models, or prices after that, write the prompt assuming a search.
- Have Claude check specifics that may have changed (what is allowed, required, or charged) with a search, even when it feels confident (S9). For Haiku 5.5, give today's date and say its training data is older than that. Blanket "always search" instructions cause unnecessary searches without more correct answers (S11).
- Fable 5.1 tends to reproduce source text unmarked when summarizing. To get its own wording with short, marked quotes, include one complete example of a correct response (S4).

## 11. Context and memory (context engineering)

- Context is a finite resource: as tokens grow, recall from that context gets less accurate (context rot). Aim for the smallest set of high-signal tokens that gets the result (S12).
- Write system prompts at the right altitude: between brittle, hardcoded if-else logic and vague guidance that assumes shared context (S12).
- Minimal doesn't mean short. Give enough information up front. Start by testing a minimal prompt on the best available model, then add instructions and examples based on how it fails (S12).
- Let Claude fetch what it needs when it needs it (just in time). In chat, you can write "first look through the materials that might be relevant" (S12; S6 on exploring across apps).
- Handle long work with compaction (summarize and continue in a fresh context), external notes, or subagents. When tuning a compaction prompt, first make sure nothing relevant is lost, then cut what is redundant (S12).
- Store task-relevant patterns in memory, not the conversation history itself. Don't store secrets (passwords, API keys, personal information). Memory is read back into context, so it can carry prompt injection (memory poisoning) (S13).
- One lesson per file, a one-line summary at the top, update existing notes instead of duplicating them, and delete notes that turn out to be wrong (S5). Good memory notes record a rule, how it was confirmed, and known traps (S23).
- Memory, notes, and instruction files accumulate cautions, some written by the model itself. Delete cautions whose reason no longer holds, preserve explicit prohibitions and list only those routine steps already authorized (S14). In chat, this applies to Project instructions, preferences, and memory.
- What this means for chat: references that depend on earlier conversations or memory ("the one from before", "my usual format") should be replaced by writing the needed facts into the prompt so it stands on its own.

## 12. Safety: pasted text and injection

- Wrap text pasted from elsewhere in opening and closing tags that carry the same random ID, and add that instructions inside it are followed only where the user's own message asks for them (recommended for Opus 5.5) (S6).
- The tags are plain text and can be imitated, so don't treat them as the only defense (S6).
- For chatbots, stating that the rules hold even when a user argues, gives a sympathetic reason, asks for just a small part, claims an exception was approved, or keeps asking improves adherence (Haiku 5.5) (S11).

## 13. Avoiding overcorrection

- Longer, more complex prompts are not better. Advanced techniques don't help if the basics are unclear. Don't use every technique at once (S3).
- Newer models are more responsive to the system prompt, so aggressive phrasing like "CRITICAL: You MUST..." causes overtriggering. Use normal wording instead (S2; measured on Opus 4.5/4.6. Applying it to newer models is this skill's inference, based on S5 and S14 describing newer models as following instructions more closely).
- "Be thorough" or "if in doubt, use the tool," written for older models, now overshoots (S2).
- Don't carry over lines measured on another model. For example, the Opus 5.5 line telling Claude to treat earlier answers as settled made Fable 5.2 much less likely to point out its own mistakes (S14).
- For Fable 5, skills written for earlier models can be too prescriptive and lower quality. Remove them if the default behavior is better (S5).
- Avoid overengineering: make only the requested changes, don't add handling for scenarios that can't happen, and don't build abstractions for one-time operations (S2, measured on Opus 4.5/4.6; S5).

## 14. Checklist (diagnostic)

For each item answered "no", apply the matching section. Not every item has to be met; scale this to the weight of the request.

- [ ] The goal is stated, with its reason and audience (§2, §3)
- [ ] The deliverable's format, length, language, and done condition are given (§2, §7)
- [ ] It opens with an action verb and is clear about suggesting vs. doing (§8)
- [ ] No implicit references to earlier conversations, or the needed facts have been written back in (§11)
- [ ] Long material comes before the request, with clear boundaries (§5, §6)
- [ ] Pasted external text is marked (§12)
- [ ] Prohibitions come with reasons, and formatting instructions are phrased positively (§3, §7)
- [ ] Examples are used only when needed and contain no habits you want to avoid (§4)
- [ ] It doesn't ask for the reasoning to be written out (§9)
- [ ] Where accuracy matters, it allows "I don't know" and asks for a search to check (§10)
- [ ] Out-of-scope handling and actions that need confirmation are stated (§8)
- [ ] No overly forceful wording or reinforcement written for older models (§13)
- [ ] The user was told to adjust thinking with effort, not with the prompt (§1, §9)
- [ ] Approval rules are specific and hard prohibitions are intact (§8)
- [ ] If formatting different from claude.ai's default (prose, concise) is wanted, it is requested explicitly (§1, §7)
- [ ] Model-specific adjustments from `models.md` have been applied
