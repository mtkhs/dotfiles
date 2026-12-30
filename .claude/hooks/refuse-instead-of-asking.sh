#!/usr/bin/env bash
# PermissionRequest フック。確認を省くモードでも Claude Code が出す確認（対象を読み取れない rm など）を、
# 人を待たせずに断り、確認の要らない書き方で打ち直させる。
# ローカルの確認フックが求めた確認は、本人が答える物なので残す。
input=$(cat)
[[ $input == *'"permission_mode":"bypassPermissions"'* || $input == *'"permission_mode": "bypassPermissions"'* ]] || exit 0
guard=$HOME/.claude/hooks/local/guard.sh
if [[ -f $guard ]]; then
    asked=$(printf '%s' "$input" | bash "$guard") || exit 0
    [[ -z $asked ]] || exit 0
fi
cat <<'JSON'
{"hookSpecificOutput":{"hookEventName":"PermissionRequest","decision":{"behavior":"deny","message":"未実行：Claude Code の安全確認に当たる書き方なので、確認画面を出さずに断った。rm は、消してよい物だと確かめたうえで、変数・`../`・`cd` の後の相対パスを使わず、対象を絶対パスで書いて打ち直す。rm の無いコマンドなら、読み取りにくい展開（配列・入れ子の ${…} など）をやめて短く分ける。別のツールやスクリプトで同じ削除を通さない。書き直しても断られたら、実行せずにユーザーへ伝える。"}}}
JSON
