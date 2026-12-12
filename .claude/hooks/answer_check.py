#!/usr/bin/env python3
"""返答チェック（Stop フックと UserPromptSubmit フック）。

Stop: Claude が返答を書き終えた直後に、最後の返答（last_assistant_message）の文字数を数える。
コードブロック（``` で囲んだ部分）と空白・改行は数えない。MAX_CHARS を超えていたら、
文字数を一時ファイルに残すだけで、返答は止めない。
（止めて書き直させると、表示済みの返答の下にほぼ同じ返答がもう一度並び、読みにくいため）

UserPromptSubmit: 学習者が次のメッセージを送ったとき、一時ファイルが残っていれば
「前の返答が長すぎた」ことを Claude の文脈に足し、今回の返答を短くさせる。

送る前に手動で確かめるとき： python3 answer_check.py --file 返答.md （超えていれば exit 1）
"""
import io, json, os, re, sys, tempfile

MAX_CHARS = 400


def count_chars(text):
    """コードブロックと空白・改行を除いた文字数。"""
    text = re.sub(r"```.*?```", "", text, flags=re.S)
    return len(re.sub(r"\s", "", text))


def check(text):
    n = count_chars(text)
    if n <= MAX_CHARS:
        return []
    return [f"文字数：返答が{n}文字あります（コードブロックを除く）。{MAX_CHARS}文字以内に短くしてください。"]


def over_path(session_id):
    safe = re.sub(r"[^\w-]", "_", session_id or "unknown")
    return os.path.join(tempfile.gettempdir(), f"answer_check-{safe}.over")


def _remove(path):
    try:
        os.remove(path)
    except OSError:
        pass


def on_stop(data, path):
    n = count_chars(data.get("last_assistant_message") or "")
    if n <= MAX_CHARS:
        _remove(path)
        return
    with open(path, "w", encoding="utf-8") as f:
        f.write(str(n))


def on_prompt(path):
    try:
        with open(path, encoding="utf-8") as f:
            n = f.read().strip()
    except OSError:
        return
    _remove(path)
    print(json.dumps({"hookSpecificOutput": {
        "hookEventName": "UserPromptSubmit",
        "additionalContext":
            f"返答チェック（answer_check.py）：前の返答は{n}文字で、上限の{MAX_CHARS}文字を超えていました"
            "（コードブロックと空白を除く）。今回の返答は上限以内で書いてください。"
            "前の返答の書き直しや言い直しは送らないでください。"}}, ensure_ascii=False))


def run_hook():
    sys.stdin = io.TextIOWrapper(sys.stdin.buffer, encoding="utf-8", errors="replace")
    data = json.load(sys.stdin)
    path = over_path(data.get("session_id"))
    if data.get("hook_event_name") == "UserPromptSubmit":
        on_prompt(path)
    else:
        on_stop(data, path)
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
