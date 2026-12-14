# Contributing

Thanks for your interest. This project is maintained by one person, and every change is reviewed and merged by the maintainer (@sdn0303). Please read this before you open a pull request.

## Start with an issue

Open an issue before you write code or text, unless the change is a typo or a broken link. Describe the problem, and for changes to the references, link the official page that supports the change. Pull requests for changes that were not discussed first may be closed.

## What a good change looks like

- **References** (`skills/cld/references/` and `skills/gpt/references/`): every claim cites a source ID from `sources.md`. Use the target provider’s official docs, blog, help center or release notes. Keep source IDs local to each skill. Community guides can be noted, but they never override an official source. When a source disagrees with the current text, follow the source and record the retrieval date in `sources.md`.
- **Each skill** (`SKILL.md`): keep it short. Details belong in the references.
- **Linters and tests** use Bash 3.2 and portable awk. Handle arguments, input and exit status in `lint_prompt.sh`. Keep rules and formatting in `lint_prompt.awk`. Pass prompt text on stdin. Keep each skill usable on its own. Test rule changes against both matching and nonmatching inputs and check exit status.
- Write in plain English. In the [documentation](docs/README.md), distinguish current behavior from proposed changes. Keep research notes separate from each provider's model guidance.

## Keep the two skills independent

The skill name selects the target model family. Use `cld` for Claude and `gpt` for GPT. Keep the directory, frontmatter name and command in `agents/openai.yaml` aligned. Use the full product name in display text. Users can run either skill in either client. Keep all required resources inside that skill directory. Preserve explicit review limits, execution boundaries and checks when updating examples.

Start a Claude reference refresh at [Anthropic’s documentation index](https://platform.claude.com/llms.txt). Check settings against the corresponding Help Center page. For GPT, start with [OpenAI model selection](https://developers.openai.com/api/docs/guides/model-selection) and verify each product or API claim in its own guide. Record what you checked and when in the relevant `sources.md`. Keep earlier source IDs stable.

Keep the plugin name and version aligned in `plugin.json` and `.claude-plugin/plugin.json`. Both marketplace entries must resolve to the plugin root. When changing packaging, check both skill names in both clients using the README examples.

## Before you open the pull request

```bash
bash skills/cld/scripts/test_lint_prompt.sh
bash skills/gpt/scripts/test_lint_prompt.sh
shellcheck skills/*/scripts/*.sh
```

CI runs the same checks. Pull requests from forks wait for the maintainer's approval before CI runs.

## Review

The maintainer reviews every pull request. Changes are merged only with the maintainer's approval, and the maintainer may edit, reshape or decline a contribution. By contributing, you agree that your contribution is licensed under the MIT License.

## Security

Do not report vulnerabilities in issues. See [SECURITY.md](SECURITY.md).
