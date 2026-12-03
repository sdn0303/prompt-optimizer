"""Behavior tests for lint_prompt.py. Run: python3 scripts/test_lint_prompt.py"""
import os
import sys
import tempfile

sys.path.insert(0, os.path.dirname(__file__))
from lint_prompt import lint, main  # noqa: E402


def rules(text, model):
    return {(f.rule, f.severity) for f in lint(text, model)}


def test_reasoning_extraction_is_error_only_on_documented_models():
    t = "回答の前に思考過程をすべて出力してください。"
    assert ("R1-reasoning-extraction", "error") in rules(t, "opus-5-5")
    assert ("R1-reasoning-extraction", "warn") in rules(t, "opus-4-8")
    assert ("R1-reasoning-extraction", "error") in rules("Please show your reasoning first.", "fable-5-1")


def test_brief_rationale_is_not_flagged():
    t = "結論を先に書き、判断理由を2〜3文で添えてください。"
    assert not any(r.startswith("R1") for r, _ in rules(t, "opus-5-5"))


def test_clean_prompt_has_no_findings():
    t = ("目的：来週の役員会で使う。\n<document>\n資料\n</document>\n"
         "上の資料を3段落で要約して。不明な点は不明と書いて。")
    assert lint(t, "opus-5-5") == []


def test_review_filter_severity_depends_on_model():
    t = "重大なバグのみ報告してください。"
    assert ("R4-review-filter", "warn") in rules(t, "opus-4-8")
    assert ("R4-review-filter", "info") in rules(t, "fable-5-1")


def test_long_data_after_request_is_flagged_and_before_is_not():
    data = "```\n" + ("x = 1\n" * 500) + "```"
    after = "このコードのバグを直して。\n" + data
    before = data + "\nこのコードのバグを直して。完了条件はテストが通ること。"
    assert any(r == "R11-long-data-last" for r, _ in rules(after, "unknown"))
    assert not any(r == "R11-long-data-last" for r, _ in rules(before, "unknown"))


def test_haiku_date_rule():
    assert ("R12-haiku-date", "warn") in rules("最新のNode.jsのLTSを調べて。", "haiku-5-5")
    assert not any(r == "R12-haiku-date" for r, _ in rules("今日は2026-10-23。最新のNode.jsのLTSを調べて。", "haiku-5-5"))


def test_exit_code_reflects_errors():
    tmp = os.path.join(tempfile.mkdtemp(), "_lint_case.txt")
    with open(tmp, "w", encoding="utf-8") as f:
        f.write("思考過程をそのまま出力して")
    assert main([tmp, "--model", "sonnet-5-5"]) == 1
    with open(tmp, "w", encoding="utf-8") as f:
        f.write("要点を3つ挙げて。")
    assert main([tmp, "--model", "sonnet-5-5"]) == 0


def test_fable52_reasoning_extraction_is_error():
    assert ("R1-reasoning-extraction", "error") in rules("思考過程をすべて出力して", "fable-5-2")


def test_fable52_think_less_line_points_to_effort():
    fs = [f for f in lint("熟考せずに直接答えて。", "fable-5-2") if f.rule.startswith("R9")]
    assert fs and "Effort" in fs[0].message


def test_deliberation_line_is_only_info_on_opus55():
    assert ("R9-thinking-suppression", "info") in rules("熟考せずに直接答えて。", "opus-5-5")
    assert not any(r == "R9-thinking-suppression" for r, _ in rules("熟考せずに直接答えて。", "sonnet-5"))


def test_fable52_specific_rules():
    assert ("R17-hard-style-limit", "warn") in rules("一文は20語以内で書いて。", "fable-5-2")
    assert ("R18-answer-as-done", "warn") in rules("以前の回答を確定扱いにして、新しい質問だけ考えて。", "fable-5-2")
    assert ("R19-bare-approval", "info") in rules("続けて", "fable-5-2")
    assert ("R16-absolute-never", "info") in rules("ファイルは決して削除しないで。", "fable-5-2")
    assert ("R20-code-ownership", "info") in rules("このリポジトリのバグを直して。", "fable-5-2")
    assert not any(r == "R20-code-ownership" for r, _ in rules("このリポジトリのバグを直して。変更は最小限に。", "fable-5-2"))


def test_fable52_rules_do_not_fire_on_other_models():
    t = "一文は20語以内で。以前の回答を確定扱いに。このコードを直して。"
    assert not any(r.startswith(("R16", "R17", "R18", "R19", "R20")) for r, _ in rules(t, "opus-5-5"))


def test_overall_length_limit_is_not_a_style_limit():
    assert not any(r == "R17-hard-style-limit" for r, _ in rules("300文字以内で要約して。", "fable-5-2"))


if __name__ == "__main__":
    fns = [v for k, v in dict(globals()).items() if k.startswith("test_")]
    for fn in fns:
        fn()
    print(f"{len(fns)} tests passed")
