> この文書は 2026-12-13 時点の日本語版で、参考として残しています。以後は更新しません。正本は英語版（リポジトリ直下の README.md と skills/prompt-optimizer/ 以下）です。英語化の際に一次資料と照合し、Haiku 5.5 も `reasoning_extraction` 拒否の対象であること、Fable 5.2 の拒否カテゴリに `cryptanalysis` があることなど、いくつかの点を直しています。lint は Python から bash に置き換えました。

# prompt-optimizer

Claude 向けのプラグインです。人がチャットに打ち込む粗い依頼を、指定した Claude モデルが一度で意図どおりに動けるプロンプトに書き直します。根拠は Anthropic の公式ドキュメント・ブログ・ヘルプ記事で、出典と取得日は `skills/prompt-optimizer/references/sources.md` にあります。

対象モデル：Fable 5.2 / Mythos 5.2、Fable 5.1 / Mythos 5.1、Fable 5 / Mythos 5、Opus 5.5、Opus 5、Opus 4.8、Sonnet 5.5、Sonnet 5、Haiku 5.5。

## 構成

```
.claude-plugin/plugin.json              プラグインの定義
skills/prompt-optimizer/SKILL.md        スキル本体（手順）
skills/prompt-optimizer/references/
  principles.md                         全モデル共通の原則とチェックリスト
  models.md                             モデル別の差分、claude.ai の Effort 設定、モデル選択
  sources.md                            一次資料の一覧、取得日、資料間の矛盾と採用した解決
skills/prompt-optimizer/scripts/
  lint_prompt.py                        プロンプトのアンチパターン検出
  test_lint_prompt.py                   lint のテスト
```

## テスト

```bash
python3 skills/prompt-optimizer/scripts/test_lint_prompt.py
```

lint を単体で使う場合：

```bash
python3 skills/prompt-optimizer/scripts/lint_prompt.py prompt.txt --model fable-5-2
```

## claude.ai への反映

リポジトリの中身を `.plugin` ファイル（zip）にまとめ、Claude デスクトップアプリで取り込みます。

```bash
zip -r -X prompt-optimizer.plugin .claude-plugin skills -x "*__pycache__*" -x "*.DS_Store"
```

インストール済みのプラグインはアプリの管理下にあり、直接は書き換えられません。このリポジトリを正本として扱います。

## 更新の方針

モデル別の公式ページは更新が速いので、`sources.md` の取得日より新しい記述があれば、その記述を優先して `models.md` を直します。公式ドキュメントの索引は https://platform.claude.com/llms.txt にあります。各ページは URL の末尾に `.md` を付けると Markdown で取得できます。

