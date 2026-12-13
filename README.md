# prompt-optimizer

[![test](https://github.com/sdn0303/prompt-optimizer/actions/workflows/test.yml/badge.svg)](https://github.com/sdn0303/prompt-optimizer/actions/workflows/test.yml)

A Claude plugin that turns the rough request you would type into a chat box into a prompt that a specific Claude model can act on correctly the first time. Every rule it applies traces back to Anthropic's official prompting docs, with sources and retrieval dates recorded in the repository.

It is not a template generator. It asks what you are trying to achieve, keeps what matters, cuts what doesn't, adjusts for the target model, and tells you what it assumed and what is still missing.

## What it does

- **Optimizes a request** for a named model, or for the model you are chatting with.
- **Reviews a prompt** you already wrote and explains why it gives poor results, most important problem first.
- **Writes a handoff summary** so a long conversation can continue in a new chat without losing decisions and details.
- **Drafts standing rules** for project instructions or preferences.
- **Lints prompts** for known anti-patterns with a small shell script that needs no Python or Node.

Supported models: Fable 5.2 / Mythos 5.2, Fable 5.1 / Mythos 5.1, Fable 5 / Mythos 5, Opus 5.5, Opus 5, Opus 4.8, Sonnet 5.5, Sonnet 5, Haiku 5.5.

### Example

You type:

```text
/prompt-optimizer:prompt-optimizer
Optimize this for Opus 5.5: "look at the attached sales report and tell me what's going on, keep it short"
```

The skill replies with the target model and its assumptions, then a prompt like:

```text
I need to understand what changed in the attached sales report so that I can {{what you'll do with it}}.

<document source="sales report (attached)">
{{attached report}}
</document>

Summarize the {{number}} changes in the report that matter most, each with the figure from the report
that supports it. If the report doesn't explain a change, say so rather than guessing.
Keep it under {{length}} words, as short paragraphs, starting with the most important change.
```

It follows with a short list of what changed and why (with sources), and the open questions behind each `{{placeholder}}`: here, what the summary is for decides which changes count as important. When useful, it also suggests the Effort level to pick in the model menu.

## Install

### Claude Code

```text
/plugin install prompt-optimizer --marketplace sdn0303/prompt-optimizer
```

On Claude Code versions before 2.1.275, add the marketplace first:

```text
/plugin marketplace add sdn0303/prompt-optimizer
/plugin install prompt-optimizer@prompt-optimizer
```

### Claude desktop app and claude.ai

Build the plugin archive and import it in the Claude desktop app:

```bash
git clone https://github.com/sdn0303/prompt-optimizer.git
cd prompt-optimizer
zip -r -X prompt-optimizer.plugin .claude-plugin skills -x "*.DS_Store" -x "*/.claude/*"
```

To update, rebuild the archive from the latest `main` and import it again. Plugins installed in the app are managed by the app, so edit this repository rather than the installed copy.

### As a plain skill

If your client loads skills from a directory, copy `skills/prompt-optimizer` into it, for example `~/.claude/skills/prompt-optimizer`.

## Usage

Invoke the skill by name, or just ask in your own words. Requests such as "optimize this prompt", "make this work better with Sonnet", "why does this prompt give bad answers?" or "write a summary so I can continue in a new chat" trigger it. Japanese requests work too.

```text
/prompt-optimizer:prompt-optimizer Rewrite this for Haiku 5.5: find the newest Node.js LTS and tell me if we should upgrade
```

Tips:

- **Name the target model** if it differs from the one you are chatting with. Advice differs between models, and the skill says which model it assumed.
- **Say why you need the result and who will use it.** The skill will not invent goals, numbers or requirements. It leaves gaps as `{{placeholders}}` and lists them under "Open questions".
- **Paste your existing prompt** to get a review. Problems come first, then the revised prompt.
- **Expect chat-level advice.** In chat you control the message text and the model menu (model and Effort), not API parameters. The skill recommends an Effort level instead of "think harder" lines.

The optimized prompt comes back in the language you write in.

## Prompt linter

`skills/prompt-optimizer/scripts/lint_prompt.sh` flags patterns that the docs say hurt results, such as asking for written-out reasoning (which several models refuse), shouting in capitals, formatting rules phrased only as prohibitions, or long material placed after the request. Some rules apply only to certain models.

```bash
bash skills/prompt-optimizer/scripts/lint_prompt.sh --model fable-5-2 prompt.txt
pbpaste | bash skills/prompt-optimizer/scripts/lint_prompt.sh --model opus-5-5 -
bash skills/prompt-optimizer/scripts/lint_prompt.sh --json --model sonnet-5-5 prompt.txt
```

Models: `fable-5-2`, `fable-5-1`, `fable-5`, `opus-5-5`, `opus-5`, `opus-4-8`, `sonnet-5-5`, `sonnet-5`, `haiku-5-5`, `unknown`.

Each finding has a severity (`error`, `warn` or `info`), a line number, a short explanation and the source ID it is based on. The exit status is 1 when there is an error, 2 on a usage error, and 0 otherwise, so you can use it in scripts or CI. It needs only bash 3.2 or later and standard tools (grep, awk, sed, sort, tr, wc), and it understands English and Japanese prompts. The rules are heuristics: a clean result does not mean the prompt is good.

## How it works

```
.claude-plugin/
  plugin.json             Plugin manifest
  marketplace.json        Marketplace entry for Claude Code
skills/prompt-optimizer/
  SKILL.md                The workflow the skill follows
  references/
    principles.md         Principles and checklist shared by all models
    models.md             Differences by model, claude.ai Effort settings, choosing a model
    sources.md            Primary sources, retrieval dates, and how conflicts were resolved
  scripts/
    lint_prompt.sh        Prompt linter
    test_lint_prompt.sh   Linter tests
docs/                     Japanese edition (reference)
```

`SKILL.md` keeps the workflow short. The model reads `principles.md`, plus only the section of `models.md` for the target model, when it needs them. Every claim in the references carries a source ID (S1, S2, …) pointing into `sources.md`. Where sources disagree, `sources.md` records the conflict and the resolution.

## Development

Run the linter tests:

```bash
bash skills/prompt-optimizer/scripts/test_lint_prompt.sh
```

CI runs the tests on Ubuntu and macOS and runs [ShellCheck](https://www.shellcheck.net/) on the scripts.

### Keeping the references current

Anthropic updates the per-model pages often. When a page says something newer than the retrieval date in `sources.md`, follow the page and update `models.md`.

1. Start from the docs index, https://platform.claude.com/llms.txt. Appending `.md` to any docs URL returns Markdown.
2. Check claude.ai UI facts (Effort, the thinking toggle) in the help article listed as S18, and the apps' default behavior in the release notes for system prompts.
3. Record what you reread, and how fully, in the retrieval history in `sources.md`. Add new sources as new S IDs, and conflicts as new C IDs.
4. If a change affects the linter, update `lint_prompt.sh` and add a test.

## Contributing

Issues and pull requests are welcome. For changes to the references, cite the official page that supports the change. Pages that only repeat official docs (community guides) may be noted, but they never override a primary source.

## Japanese edition

The Japanese text this project started from is kept in [`docs/`](docs/) for reference: [README](docs/README_ja.md), [SKILL](docs/SKILL_ja.md), [principles](docs/principles_ja.md), [models](docs/models_ja.md), [sources](docs/sources_ja.md). It reflects the state of 2026-12-13 and is not kept in sync. The English files are the canonical version.

## License

[MIT](LICENSE)

## Disclaimer

This is an independent project. It is not made, endorsed or maintained by Anthropic. "Claude" and the model names belong to Anthropic. The guidance summarizes Anthropic's public documentation as of the retrieval dates in `sources.md`, which may since have changed.
