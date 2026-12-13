> この文書は 2026-12-13 時点の日本語版で、参考として残しています。以後は更新しません。正本は英語版（リポジトリ直下の README.md と skills/prompt-optimizer/ 以下）です。英語化の際に一次資料と照合し、Haiku 5.5 も `reasoning_extraction` 拒否の対象であること、Fable 5.2 の拒否カテゴリに `cryptanalysis` があることなど、いくつかの点を直しています。lint は Python から bash に置き換えました。

# 一次資料と矛盾の記録

初版の取得日：2026-10-23（JST、S1〜S13 は日本語版を参照）。
更新：2026-12-03。S1・S2・S4〜S11 は英語版（`.md`）を取り直して現行の記述と照合し、S14〜S24 を追加した。S12・S13 は取り直していない（初版の記述のまま）。
更新：2026-12-13。S14・S21 と S6・S9・S11 を英語版で取り直し、節見出しを全部確認したうえで、Fable 5.2 の「最後まで続ける」、Opus 5.5 の「Prompts written for thinking disabled」「User-facing progress updates」、Sonnet 5.5 の「Mid-turn user messages」「Tools for complex visual inputs」、Haiku 5.5 の「Mid-turn user messages」の各節を全文で読んだ。S25・S26 は「Behavior differences」の節だけ読み、S18 は本文を全文読んだ。API のリリースノート（12-03〜12-11）にモデル・プロンプトに関わる変更はなく、新しいモデルもない。S17・S22 は取得したが照合していない。S12・S13・S15・S16・S19・S20・S23・S24 と K1・K2 は取り直していない。
2026-12-03 の読み方は資料ごとに違うので記録しておく。全文を読んだのは S14・S18・S1・S2・S4〜S11（S1・S2・S4〜S11 は旧記述との照合として）。部分的に読んだのは、S15（モデル仕様・挙動の違い・拒否・料金・提供先の節）、S17 と S24（製品情報・語調と書式・知識カットオフの節）、S22（Fable 5.1 と Opus 5.5 からの移行の節と、プリフィル・サンプリングの行）。S16・S19・S20・S23 は本文テキストの前半から関係する段落を読んだ。K1・K2 は冒頭の一画面分だけ。S3 はページを取り直し、題名と記述の変化を確認した。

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
| S14 | Prompting Claude Fable 5.2 | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-2 | effort の合わせ方、途中終了、承認、コードの所有者、長いターンの進捗、サブエージェント、慎重さの蓄積、旧モデル向け指示の見直し、報告の読みやすさ、拒否 |
| S15 | What's new in Claude Fable 5.2 | https://platform.claude.com/docs/en/models/fable-5-2/whats-new-fable-5-2 | 仕様（1M コンテキスト、128k 出力、思考常時オン）、挙動の違い、拒否とフォールバック、料金、提供先 |
| S16 | Introducing Claude Fable 5.2 and Claude Mythos 5.2（2026-11-09） | https://www.anthropic.com/claude-fable-and-mythos-5-2 | 公開日、Fable と Mythos の関係、Claude アプリと Claude Code の既定 effort は medium、モデル選択の推奨（Opus 5.5 から） |
| S17 | Claude Fable 5.2 system prompts（claude.ai、2026-11-09 版） | https://platform.claude.com/docs/en/release-notes/system-prompts/claude-fable-5-2 | claude.ai が既定で与える語調・書式・質問・知識カットオフの指示 |
| S18 | Change the model, effort, and thinking settings（ヘルプ記事） | https://support.claude.com/en/articles/8664678-change-the-model-effort-and-thinking-settings | claude.ai の Effort 選択の対象モデル、思考をオフにできないモデル、途中変更 |
| S19 | Using Claude Opus 5.5 as your daily driver for knowledge work（Claude ブログ） | https://claude.com/resources/articles/using-claude-opus-5-5-as-your-daily-driver-for-knowledge-work | モデル選択、チャットでのプロンプト習慣の変え方（完成物を頼む、最初に完成形、熟考指示の削除、画像を添付、避けるスタイルの明示） |
| S20 | How to select the right effort setting in Claude（Claude Academy） | https://academy.claude.com/tutorials/how-to-select-the-right-effort-setting-for-claude-cowork-and-chat | effort の意味、上げる／下げる兆候、モデル変更より effort 調整 |
| S21 | Models overview | https://platform.claude.com/docs/en/models/overview | 現行モデル一覧、API ID、既定 effort、知識カットオフ（2026年6月） |
| S22 | Claude Fable 5.2 and Claude Mythos 5.2 migration guide | https://platform.claude.com/docs/en/models/fable-5-2/migration-guide | Fable 5.1・Opus 5.5 からの移行。プリフィル 400、`temperature` 等は省く、既定 effort の差 |
| S23 | The components of agent memory（Anthropic Engineering、2026-11-06） | https://www.anthropic.com/research/components-of-agent-memory | 良い記憶の中身（規則と根拠、落とし穴）、モデル世代ごとの記憶の使い方 |
| S24 | Claude Opus 5.5 system prompts（claude.ai、2026-11-09 版） | https://platform.claude.com/docs/en/release-notes/system-prompts/claude-opus-5-5 | 書式の既定（報告・文書は箇条書きなしの散文）が S17 と同じであることの確認 |
| S25 | What's new in Claude Opus 5.5 | https://platform.claude.com/docs/en/models/opus-5-5/whats-new-opus-5-5 | Opus 5 からの挙動の違い（既定 effort、思考量、`cryptanalysis` 拒否、図表の読み取り） |
| S26 | What's new in Claude Sonnet 5.5 | https://platform.claude.com/docs/en/models/sonnet-5-5/whats-new-sonnet-5-5 | Sonnet 5 からの挙動の違い（effort の再較正、`between_tools`、拒否カテゴリ） |

### コミュニティ資料（参考扱い）

一次資料と食い違う場合は一次資料を採る。数値や文例はここから引かない。

| ID | 資料 | URL | 使い方 |
|---|---|---|---|
| K1 | Fable 5.2 Best Practices: Tell It the Codebase Is Yours（claudefa.st） | https://claudefa.st/blog/guide/development/fable-5-2-best-practices | S14 の各節を Claude Code の設定箇所に対応づけた解説。数値と所有の文例が現行の S14 と違う（C8） |
| K2 | How to Prompt Claude Fable 5.2（promptessor） | https://promptessor.com/blog/claude-fable-5-2-prompting-guide | S14 の要約とテンプレート集。新しい事実は含まない |

補足：S3 は本文の日付が 2025-11-10 の記事で、S2（継続更新）より古い。2026-12-03 時点で題名が「Best practices for prompt engineering for 2026」に変わり、Claude 5 世代ではプロンプトがコンテキストエンジニアリングに近づく（足場を減らし、中身を選ぶ）という一文が加わった。本文は Claude 4.x 前提のまま（プリフィル、手動 CoT、XML タグを「以前ほど要らない」とする扱い）なので、C1〜C4・C7 の解決は変えない。S13 は Sonnet 4.6 と `budget_tokens` を前提にした古いコード例を含む。2026-12-03 の照合で、S4〜S11 の既存記述と矛盾したのは Sonnet 5.5 の「頼まれていない追加」の条件だけ（旧：高 effort のとき、現行：どの effort でも）。S4〜S11 のページ本文に Fable 5.2 への言及はない。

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

| C8 | K1 は所有の一文で重複統合が「約半数」、出力トークン約1.5倍、「ついでのリファクタ禁止」併記で「約3分の1」と書く。現行の S14 は約75%、7〜8割増、「半数超」で、文例も違う | S14 の数値と文例 | 一次資料が改訂された可能性が高い。コミュニティ記事は公開時点の写し |
| C9 | S6 は Opus 5.5 のチャット用に「以前の回答を確定扱いにする」2文を示す。S14 は同じ文が Fable 5.2 で誤りの自己指摘を大きく減らしたと報告 | Opus 5.5 でだけ、分析を積み重ねない用途に限って使う。Fable 5.2 には持ち込まない | モデル名付きの記述はそのモデルでの測定（S2） |
| C10 | S6 は Opus 5.5 で「熟考せず直接答えて」が思考を減らしうるとする。S14・S15 は Fable 5.2 では medium 以上で効かないとする | Fable 5.2 では effort を下げるよう案内し、その一文は入れない | 同上 |
| C11 | Fable 5.2 の既定 effort：API は high（S14, S15, S21）、Claude アプリと Claude Code は medium（S16） | API の話かアプリの話かで分けて書く。アプリではメニューの「Default」表示を正とする（S18） | どちらも一次資料で、対象が違うだけ |
| C12 | S17（claude.ai のシステムプロンプト）は、プロンプトの助言の例に「段階的な推論を促す」を挙げる。S4〜S7, S9, S14 は推論の書き出しが拒否されうるとする | 「よく考えて」程度は可、推論を本文に書き出させる指示は不可 | 前者は思考のさせ方、後者は本文への書き出しの話で、両立する |

## 鮮度の扱い

モデル別ページは更新頻度が高い。本スキルの記述と現行ページが食い違う場合は現行ページを優先し、`models.md` を更新する。索引は https://platform.claude.com/llms.txt から辿れる（2026-12-13 再確認。モデル別プロンプトページ、What's new、移行ガイドが並ぶ）。各ページは URL 末尾に `.md` を付けると Markdown で取れる。claude.ai の UI の事実は support.claude.com のヘルプ記事、アプリ側の既定挙動は release-notes/system-prompts で確認する。

