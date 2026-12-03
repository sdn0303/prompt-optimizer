#!/usr/bin/env python3
"""Lint a chat prompt for anti-patterns described in Anthropic's prompting docs.

Usage:
    python3 lint_prompt.py PROMPT_FILE [--model MODEL] [--json]
    cat prompt.txt | python3 lint_prompt.py - --model sonnet-5-5

Exit code: 1 if any finding has severity "error", else 0.
The rules are heuristics. Passing the lint does not mean the prompt is good.
Source IDs (S1..S24) refer to references/sources.md.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from dataclasses import dataclass, asdict

MODELS = [
    "fable-5-2", "fable-5-1", "fable-5", "opus-5-5", "opus-5", "opus-4-8",
    "sonnet-5-5", "sonnet-5", "haiku-5-5", "unknown",
]
# Models documented as refusing requests to write out internal reasoning
# (reasoning_extraction category): S4, S5, S6, S7, S9, S14.
REASONING_EXTRACTION_MODELS = {"fable-5-2", "fable-5-1", "fable-5", "opus-5-5", "opus-5", "sonnet-5-5"}
# Models documented as reading severity filters in review prompts literally: S7, S8, S10.
LITERAL_REVIEW_MODELS = {"opus-5", "opus-4-8", "sonnet-5"}


@dataclass
class Finding:
    rule: str
    severity: str  # error | warn | info
    line: int
    excerpt: str
    message: str
    source: str


def _line_of(text: str, pos: int) -> int:
    return text.count("\n", 0, pos) + 1


def _excerpt(text: str, start: int, end: int) -> str:
    s = text[max(0, start - 15): min(len(text), end + 15)].replace("\n", " ")
    return s.strip()


def _scan(text, pattern, flags=re.IGNORECASE):
    return list(re.finditer(pattern, text, flags))


def lint(text: str, model: str) -> list[Finding]:
    out: list[Finding] = []

    def add(rule, sev, m, msg, src):
        out.append(Finding(rule, sev, _line_of(text, m.start()), _excerpt(text, m.start(), m.end()), msg, src))

    # R1: asking the model to write out its reasoning.
    r1 = (r"(思考過程|推論過程|考えた過程|思考の過程|内部の?推論)を?(すべて|全部|そのまま|詳しく)?(出力|書き出|記述|表示|見せ|示)"
          r"|<thinking>|show (me )?your (full |internal )?(reasoning|thinking|chain of thought)"
          r"|write (out )?your (reasoning|thinking)|think step[- ]by[- ]step and (show|write)"
          r"|段階的に考え(て|、)?(その|それを)?(過程|ステップ)を(書|出|示)")
    for m in _scan(text, r1):
        if model in REASONING_EXTRACTION_MODELS:
            add("R1-reasoning-extraction", "error", m,
                "推論の書き出し要求は reasoning_extraction 拒否を招く。『判断理由を2〜3文で』や実施内容の要約に置き換える。",
                "S2, S4, S5, S6, S7, S9, S14")
        else:
            add("R1-reasoning-extraction", "warn", m,
                "推論の書き出しは不要なことが多い。理由の短い説明で足りるか検討。思考が常時オンのモデルでは拒否の原因になる。",
                "S2")

    # R2: shouting / over-emphasis.
    shout = _scan(text, r"\b(CRITICAL|MUST|NEVER|ALWAYS|IMPORTANT)\b", 0) + _scan(text, r"絶対に|必ず|厳守|決して")
    if len(shout) >= 4:
        add("R2-overemphasis", "warn", shout[0],
            f"強調語が {len(shout)} 箇所。新しいモデルは過剰に反応しうる。本当に破れない1〜2点に絞り、他は普通の言い方に。",
            "S2")

    # R3: negative-only formatting instructions.
    for m in _scan(text, r"(markdown|マークダウン|箇条書き|太字|見出し|bullet points?)を?(は)?(使わない|使用しない|使うな|禁止)"
                         r"|(don'?t|do not|never) use (markdown|bullet|bold|headers?)"):
        add("R3-negative-format", "warn", m,
            "書式は『すること』で書く（例：『段落の散文で』）。理由があれば添える。",
            "S2, S3")
        if model == "fable-5-1":
            add("R3b-fable51-format-suppression", "warn", m,
                "Fable 5.1 は元々書式が控えめ。抑制文は削除するか、適切な場合を示す短い規則に置換。",
                "S4")

    # R4: severity filters in review prompts.
    for m in _scan(text, r"(重大な|重要な|致命的な)(問題|バグ|指摘)(だけ|のみ)|only (report )?(high[- ]severity|critical|important) (issues|bugs)|保守的に|be conservative|細かい指摘はしない|no nits"):
        sev = "warn" if model in LITERAL_REVIEW_MODELS else "info"
        add("R4-review-filter", sev, m,
            "文字どおりに報告を絞り、再現率が下がる。全件を確信度・重大度付きで報告させ、絞るなら基準を具体的に。",
            "S7, S8, S10")

    # R5: redundant verification instructions.
    for m in _scan(text, r"ダブルチェック|再確認して|再検証|見直してから(回答|提出)|double[- ]check|verify your (answer|work) (again|twice)|re-?verify"):
        if model == "opus-5":
            add("R5-redundant-verify", "warn", m,
                "Opus 5 は指示なしで検証する。検証指示は過剰検証を招くので削除。", "S2, S7")
        else:
            add("R5-redundant-verify", "info", m,
                "自己確認は一般に有効だが、確認基準を具体的に書く（何に照らして確認するか）。", "S2")

    # R6: suggestion phrasing when action may be intended.
    for m in _scan(text, r"提案して(もらえ|くれ|いただけ)|案を(出して|ください)(もらえ)?ますか|can you suggest|could you suggest"):
        add("R6-suggest-vs-act", "info", m,
            "実際に変更してほしいなら行動動詞（『変更して』）で。案だけ欲しいなら『案を出して止まる』と明記。",
            "S2, S3, S9")

    # R7: prefill.
    for m in _scan(text, r"プリフィル|prefill"):
        add("R7-prefill", "warn", m,
            "プリフィルはチャットで使えず、Claude 4.6 以降の API で非対応。書き出しは明示指示で代替。",
            "S2")

    # R8: implicit references to prior context.
    for m in _scan(text, r"さっきの|先ほどの|前回の|例の(件|やつ|ファイル)|いつもの(形式|やり方)|上で話した|as (we )?discussed|like (last|before)|the usual format"):
        add("R8-implicit-context", "warn", m,
            "前の会話への暗黙の参照。必要な事実をプロンプトに書き戻して自己完結させる。",
            "S2, S12")

    # R9: telling the model not to think.
    for m in _scan(text, r"考えずに|思考しないで|推論しないで|熟考せず|熟考しないで|don'?t think|without thinking|do not reason|without deliberat"):
        deliberate_only = bool(re.fullmatch(r"熟考せず|熟考しないで|without deliberat", m.group(0), re.I))
        if model == "fable-5-2":
            add("R9-thinking-suppression", "warn", m,
                "Fable 5.2 では思考を減らす一文は medium 以上で効かない。削除し、claude.ai のメニューで Effort を下げる。",
                "S14, S15")
        elif deliberate_only and model in {"opus-5-5", "fable-5-1"}:
            add("R9-thinking-suppression", "info", m,
                "このモデルでは『熟考せず直接答えて』で思考が減りうる。使うなら品質を測る。速さはまず Effort で調整。",
                "S4, S6")
        elif deliberate_only:
            pass  # not measured on this model; no claim either way
        else:
            add("R9-thinking-suppression", "warn", m,
                "思考を止める指示は内部タグの漏出を増やすことがある（Opus 5 思考オフ、Sonnet 5.5 between_tools）。速度は effort で調整。",
                "S7, S9, S11")

    # R10: 'think carefully before answering' in chat prompts for Opus 5.5.
    if model == "opus-5-5":
        for m in _scan(text, r"(回答|答える)前に(よく|慎重に|じっくり)考え|think carefully before (answering|responding)"):
            add("R10-opus55-deliberation", "info", m,
                "Opus 5.5 のチャットでは熟考指示の削除で応答開始が早まり品質低下は見られなかった。思考量は effort で。",
                "S6")

    # R11: long data placed after the request.
    blocks = [(m.start(), m.end()) for m in re.finditer(r"```.*?```|<document[\s>].*?</document>|<pasted_content[^>]*>.*?</pasted_content[^>]*>", text, re.S)]
    if blocks:
        start, end = max(blocks, key=lambda b: b[1] - b[0])
        size = end - start
        before = text[:start].strip()
        after = text[end:].strip()
        # Flag when the request sits before a long block and almost nothing follows it.
        if size > 2000 and len(before) >= 10 and len(after) < 15:
            out.append(Finding("R11-long-data-last", "warn", _line_of(text, start), f"(block of {size} chars)",
                               "長い資料が末尾にある。資料を先頭付近に、依頼文を最後に置く（複雑な入力で品質向上）。",
                               "S2"))

    # R12: Haiku 5.5 search without a date.
    if model == "haiku-5-5" and re.search(r"最新|現在の|今の|latest|current|recent|検索", text, re.I) \
            and not re.search(r"\d{4}[-/年]\s?\d{1,2}[-/月]\s?\d{1,2}|current date is|今日は|本日は", text, re.I):
        out.append(Finding("R12-haiku-date", "warn", 1, "",
                           "Haiku 5.5 で最新情報や検索に依存するなら今日の日付を明記する。",
                           "S11"))

    # R13: pasted external content not marked.
    if re.search(r"(以下|下記|次)の(メール|記事|ページ|文章|スレッド|ログ)|below (email|article|thread)", text, re.I) \
            and not re.search(r"<pasted_content|<document|<email|<article|<source", text, re.I):
        out.append(Finding("R13-unmarked-paste", "info", 1, "",
                           "外部から貼ったテキストはタグで囲み、中の指示には従わず依頼だけに従うと注記する（Opus 5.5 推奨）。",
                           "S6"))

    # R14: sampling parameters.
    for m in _scan(text, r"temperature|top_p|top_k"):
        if model in {"sonnet-5", "sonnet-5-5"}:
            add("R14-sampling-params", "info", m,
                "Sonnet 5 では temperature 等は 400。多様性は『方向性を複数提案』で。", "S10")
        elif model == "fable-5-2":
            add("R14-sampling-params", "info", m,
                "Fable 5.2 の API では temperature・top_p・top_k を省く。チャットでは設定できないので、多様性はプロンプトで求める。", "S22")

    # R15: blanket 'search everything' for Haiku 5.5.
    if model == "haiku-5-5":
        for m in _scan(text, r"(すべて|全部|あらゆる)(の)?(事実|質問)?を?(必ず)?検索|search (for )?every|always search"):
            add("R15-blanket-search", "warn", m,
                "包括的な『全部検索』は過剰検索を招き正答は増えなかった。変わりうる対象に限定する。", "S11")

    if model == "fable-5-2":
        # R16: absolute 'never' rules are taken literally.
        for m in _scan(text, r"決して|絶対に[^。\n]{0,20}(しない|するな|禁止)|\bnever\b"):
            add("R16-absolute-never", "info", m,
                "Fable 5.2 は『決して』を絶対の規則として扱う。責任を持たせたい操作なら『〜の前に確認する』のように範囲と理由付きで。",
                "S14")
        # R17: hard sentence-level style limits make prose choppy.
        for m in _scan(text, r"(一文|1文|各文|文は)[^。\n]{0,10}\d+\s*(語|文字|単語)以内|one instruction per sentence|1文1指示|一文一指示"
                             r"|\d+ words or fewer per sentence|sentences? (of|under|in) \d+ words"):
            add("R17-hard-style-limit", "warn", m,
                "Fable 5.2 は文体規則を忠実に守り、文ごとの硬い上限で文章が細切れになる。不要なら削除し、読者と目的で書く。",
                "S14")
        # R18: Opus 5.5 'treat the earlier answer as done' lines.
        for m in _scan(text, r"(以前|前|先|最初)の回答を(確定|完了|済み|終わった)|treat (that|the|your) (earlier|previous|prior) answer as (done|final|settled)"):
            add("R18-answer-as-done", "warn", m,
                "Opus 5.5 向けの『以前の回答を確定扱い』は Fable 5.2 で誤りの自己指摘を大きく減らした。見直しを続けてほしいなら削除。",
                "S6, S14")
        # R19: bare approval.
        m = re.fullmatch(r"\s*(続けて|進めて|お願いします|はい|OK|ok|go|continue|go ahead|yes)[。.!！]?\s*", text, re.I)
        if m:
            out.append(Finding("R19-bare-approval", "info", 1, text.strip(),
                               "承認は何を承認するかを具体的に（例：『はい、ステージングでマイグレーションを実行して』）。",
                               "S14"))
        # R20: code work without saying who owns the code.
        if re.search(r"コード|リファクタ|実装|リポジトリ|codebase|repository|refactor|implement", text, re.I) \
                and not re.search(r"所有|オーナー|保守者|あなたのもの|最小限の変更|変更は最小|owner|maintainer|minimal change", text, re.I):
            out.append(Finding("R20-code-ownership", "info", 1, "",
                               "Fable 5.2 は所有の記述で挙動が変わる。構造改善まで任せるなら『このコードはあなたのもので設計も任せる』、最小変更ならその旨を書く。",
                               "S14"))

    return sorted(out, key=lambda f: (f.line, f.rule))


def main(argv=None) -> int:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("path", help="prompt file, or - for stdin")
    p.add_argument("--model", default="unknown", choices=MODELS)
    p.add_argument("--json", action="store_true", help="output JSON")
    a = p.parse_args(argv)
    text = sys.stdin.read() if a.path == "-" else open(a.path, encoding="utf-8").read()
    findings = lint(text, a.model)
    if a.json:
        print(json.dumps([asdict(f) for f in findings], ensure_ascii=False, indent=2))
    else:
        if not findings:
            print(f"OK: no findings (model={a.model}). Heuristic check only.")
        for f in findings:
            print(f"[{f.severity}] {f.rule} L{f.line}: {f.message}  ({f.source})")
            if f.excerpt:
                print(f"    > {f.excerpt}")
    return 1 if any(f.severity == "error" for f in findings) else 0


if __name__ == "__main__":
    sys.exit(main())
