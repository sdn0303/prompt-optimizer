# 一次資料と矛盾の記録

取得日：2026-10-23（JST）。13件すべて本文を開いて読了。開けなかった URL はなし。

| ID | 資料 | URL | 主な寄与 |
|---|---|---|---|
| S1 | プロンプトエンジニアリングの概要 | https://platform.claude.com/docs/ja/build-with-claude/prompt-engineering/overview | 前提（成功基準・試験手段・草案）、プロンプト以外で解くべき問題 |
| S2 | プロンプティングのベストプラクティス | https://platform.claude.com/docs/ja/build-with-claude/prompt-engineering/claude-prompting-best-practices | 共通原則（明確さ、理由、例、XML、長文、書式、ツール、思考、エージェント、移行） |
| S3 | プロンプトエンジニアリングのベストプラクティス（ブログ、2025-11-10） | https://claude.com/ja/resources/articles/best-practices-for-prompt-engineering | チャット視点の基本技法、手法選択の判断表、トラブルシュート、やりすぎの戒め |
| S4 | Claude Fable 5.1 へのプロンプト | https://platform.claude.com/docs/ja/build-with-claude/prompt-engineering/prompting-claude-fable-5-1 | 書式控えめ、密な文、出典再現、やり切り、範囲、検索、要約6項目 |
| S5 | Claude Fable 5 のプロンプティング | https://platform.claude.com/docs/ja/build-with-claude/prompt-engineering/prompting-claude-fable-5 | 強い指示追従、境界、進捗主張の監査、理由の提示、読みやすさ、記憶 |
| S6 | Claude Opus 5.5 へのプロンプティング | https://platform.claude.com/docs/ja/build-with-claude/prompt-engineering/prompting-claude-opus-5-5 | effort 既定 medium、熟考指示の削除、貼り付けテキストのマーク、周辺確認、デザイン |
| S7 | Claude Opus 5 のプロンプティング | https://platform.claude.com/docs/ja/build-with-claude/prompt-engineering/prompting-claude-opus-5 | 冗長性、文書の長さ、過剰検証、範囲、自己訂正の実況 |
| S8 | Claude Opus 4.8 のプロンプティング | https://platform.claude.com/docs/ja/build-with-claude/prompt-engineering/prompting-claude-opus-4-8 | 文字どおりの解釈、ツール使用、デザイン既定、前もった指定、コードレビュー |
| S9 | Claude Sonnet 5.5 へのプロンプト | https://platform.claude.com/docs/ja/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-5 | 自発性と範囲、案だけ求める指示、検索、JSON 推論、コード検証 |
| S10 | Claude Sonnet 5 へのプロンプト | https://platform.claude.com/docs/ja/build-with-claude/prompt-engineering/prompting-claude-sonnet-5 | 文字どおりの解釈、temperature 非対応、デザイン、コードレビュー |
| S11 | Claude Haiku 5.5 へのプロンプト | https://platform.claude.com/docs/ja/build-with-claude/prompt-engineering/prompting-claude-haiku-5-5 | 日付と検索、早期停止、検証、システムプロンプト遵守 |
| S12 | Effective context engineering for AI agents（2025-09-29 公開、2026-10-18 更新） | https://www.anthropic.com/research/effective-context-engineering-for-ai-agents | 最小の高信号トークン、適切な高度、典型例、just-in-time、圧縮・ノート・サブエージェント |
| S13 | Memory & context management cookbook（2025-05-22 公開） | https://platform.claude.com/cookbook/tool-use-memory-cookbook | 記憶に入れるもの・入れないもの、memory poisoning、コンテキスト編集 |

補足：S1・S2 は日本語版を参照。S3 は 2025-11 時点の記事で、S2（継続更新）より古い。S13 は Sonnet 4.6 と `budget_tokens` を前提にした古いコード例を含む。

## 資料間の矛盾と、本スキルでの解決

| ID | 矛盾 | 採用 | 理由 |
|---|---|---|---|
| C1 | S3 は XML タグを「以前ほど必要ない」技法に分類。S2 は混在コンテンツで XML タグを推奨。S12 は書式の重要性が下がりつつあると述べる | 種類の違う内容が混ざる・境界が重要な場合だけタグ。それ以外は見出しと段落 | 3資料とも「混在時に有効」は一致。差は既定の扱いだけ |
| C2 | S3 はプリフィル（アシスタント応答の書き出し指定）を高度な技法として紹介。S2 は Claude 4.6 以降の API でプリフィル非対応（400）と明記 | プリフィルを使わない。書き出しは明示指示で代替（S3 自身がチャットではその代替を挙げている） | S2 のほうが新しく、チャットではそもそもプリフィル不可 |
| C3 | S2 は例を3〜5個推奨。S3 はまず1つ、合わなければ追加を推奨 | 1つから始め、不揃いなら多様な例を最大5まで | 両方の条件を満たし、トークンを抑えられる（S12 の原則とも一致） |
| C4 | S3 は「段階的に考えて」と、推論をタグで分ける手動 CoT を紹介。S2・S4〜S7・S9 は、思考が常時オンのモデルでは思考に任せ、推論の書き出しは `reasoning_extraction` 拒否を招くと述べる | 推論の書き出しを求めない。理由の短い説明や実施内容の要約は可 | 新しい一次資料を優先。拒否は実害 |
| C5 | S2 の一般原則は「最後に自己チェックを求める」。S7 は Opus 5 では検証指示を削除せよと言う | 既定は「完了条件」を書く。自己確認の指示は Opus 5 では入れない。Sonnet 5.5・Haiku 5.5 のコード変更では実行確認を明示 | モデル固有の測定を優先（S2 自身がモデル名付き記述はそのモデルでの測定と注記） |
| C6 | S13 のコード例は `thinking: {"type": "enabled", "budget_tokens": ...}`。S2 は Claude 4.7 以降で `budget_tokens` は 400 と明記 | 記憶の原則（入れるもの・入れないもの・注入リスク）だけを採用し、API 設定例は使わない | S13 は古いモデル前提 |
| C7 | S3 はロールプロンプティングを控えめに推奨（狭すぎる役割は有用性を下げる）。S2 はシステムプロンプトでの役割設定を有効とする | 役割は一文で十分なときだけ、視点や評価軸の明示を優先 | 両者とも「一文の役割は有効、過剰は不要」で両立 |

## 鮮度の扱い

モデル別ページは更新頻度が高い。本スキルの記述と現行ページが食い違う場合は現行ページを優先し、`models.md` を更新する。索引は各サイトの `llms.txt`（例：https://platform.claude.com/llms.txt、未確認）から辿れる場合がある。
