# Security policy

## Reporting a vulnerability

Please do not report security problems in public issues or pull requests.

Report them privately through GitHub: open the repository's **Security** tab and choose **Report a vulnerability**. Include what you found, how to reproduce it, and what an attacker could do with it.

If the report is confirmed, the fix is released first and the details are disclosed afterwards, with credit to you unless you prefer otherwise.

## Scope

This plugin packages Markdown instructions and Bash linters for Claude and GPT. We welcome reports about

- a linter executing prompt text, exposing its contents or accessing unrelated files,
- instructions in either skill that would lead the assistant to follow text injected through pasted content, or
- anything in the repository's CI configuration that exposes credentials or lets a pull request run with write access.

For issues in a host or model, follow the relevant provider’s security reporting process at [Anthropic](https://www.anthropic.com/responsible-disclosure-policy) or [OpenAI](https://openai.com/security/).
