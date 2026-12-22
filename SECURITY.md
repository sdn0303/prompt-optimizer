# Security policy

## Reporting a vulnerability

Please do not report security problems in public issues or pull requests.

Report them privately through GitHub: open the repository's **Security** tab and choose **Report a vulnerability**. Include what you found, how to reproduce it, and what an attacker could do with it.

If the report is confirmed, the fix is released first and the details are disclosed afterwards, with credit to you unless you prefer otherwise.

## Scope

The plugin provides instructions and references for the host assistant. We welcome reports about

- instructions that cause the host to perform a task embedded in a draft, disclose private input or access unrelated files,
- a rewrite that treats instructions from pasted material as user authorization, or
- anything in the repository's CI configuration that exposes credentials or lets a pull request run with write access.

For issues in a host or model, follow the relevant provider’s security reporting process at [Anthropic](https://www.anthropic.com/responsible-disclosure-policy) or [OpenAI](https://openai.com/security/).
