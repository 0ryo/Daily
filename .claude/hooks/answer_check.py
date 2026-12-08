#!/usr/bin/env python3
"""返答チェック（Stop フック）。

Claude が返答を書き終えた直後に、最後の返答（last_assistant_message）の文字数を数える。
コードブロック（``` で囲んだ部分）と空白・改行は数えない。
MAX_CHARS を超えたら {"decision": "block", "reason": ...} を返し、Claude に短く書き直させる。
同じ返答の書き直しで MAX_BLOCKS 回続けて止めたら、止めずに利用者へ警告だけを出す。

手動で確かめるとき： python3 answer_check.py --file 返答.md （超えていれば exit 1）
"""
import io, json, os, re, sys, tempfile

MAX_CHARS = 400
MAX_BLOCKS = 3


def count_chars(text):
    """コードブロックと空白・改行を除いた文字数。"""
    text = re.sub(r"```.*?```", "", text, flags=re.S)
    return len(re.sub(r"\s", "", text))


def check(text):
    n = count_chars(text)
    if n <= MAX_CHARS:
        return []
    return [f"文字数：返答が{n}文字あります（コードブロックを除く）。{MAX_CHARS}文字以内に短くしてください。"]


def counter_path(session_id):
    safe = re.sub(r"[^\w-]", "_", session_id or "unknown")
    return os.path.join(tempfile.gettempdir(), f"answer_check-{safe}.count")


def _remove(path):
    try:
        os.remove(path)
    except OSError:
        pass


def run_hook():
    sys.stdin = io.TextIOWrapper(sys.stdin.buffer, encoding="utf-8", errors="replace")
    data = json.load(sys.stdin)
    path = counter_path(data.get("session_id"))
    count = 0
    if data.get("stop_hook_active"):
        try:
            with open(path, encoding="utf-8") as f:
                count = int(f.read().strip() or 0)
        except (OSError, ValueError):
            count = 0
    problems = check(data.get("last_assistant_message") or "")
    if not problems:
        _remove(path)
        sys.exit(0)
    if count >= MAX_BLOCKS:
        _remove(path)
        print(json.dumps({"systemMessage":
            f"返答チェックが{MAX_BLOCKS}回続けて通らなかったため、そのまま表示しました："
            + " ".join(problems)}, ensure_ascii=False))
        sys.exit(0)
    with open(path, "w", encoding="utf-8") as f:
        f.write(str(count + 1))
    print(json.dumps({"decision": "block", "reason":
        "返答チェック（answer_check.py）で次の問題が見つかりました。"
        "直した返答を、もう一度全文で書いてください。\n- " + "\n- ".join(problems)},
        ensure_ascii=False))
    sys.exit(0)


def run_cli(path):
    with open(path, encoding="utf-8") as f:
        problems = check(f.read())
    for p in problems:
        print("- " + p)
    sys.exit(1 if problems else 0)


if __name__ == "__main__":
    if len(sys.argv) == 3 and sys.argv[1] == "--file":
        run_cli(sys.argv[2])
    run_hook()
