# .claude の構成

どのフォルダのセッションでも使う、Claude Code の設定。install が `~/.claude` に写す。このファイルは、Claude Code に自動では読まれない。

| 場所 | 書くこと | 見分け方 |
|---|---|---|
| `USER.md` | ユーザーの考え方と好み | Claude がいなくても成り立つ |
| `SOUL.md` | Claude の姿勢と話し方 | いつでも当てはまる |
| `rules/` | 用件を進める時の手順と決まり。話題ごとに 1 ファイル | 「〜の時は、〜する」と書ける |
| `AGENTS.md` | `rules/` を指す 1 行だけ。形式を揃えるために置く | 決まりは書き足さない |
| `CLAUDE.md` | 入口。`USER.md`・`SOUL.md`・`AGENTS.md` の読み込みと、Claude Code だけの話 | ほかのツールでは意味が無い |
| `agents/` | 裏方（subagent）の役 | 1 つの役に 1 ファイル |
| `skills/` | 必要な時だけ読む手順 | 1 つの関心事に 1 つ |
| `hooks/`・`settings.json` | 自動で動く処理と、許可の設定 | |

- `USER.md`・`SOUL.md`・`AGENTS.md` の分け方は OpenClaw に合わせる。既存の形式なら、使い回しやすいため
- `rules/` は Claude Code が自動で読む。ほかのツールで使う時は、`rules/` も読ませる
- 公開リポジトリなので、氏名・連絡先・サービス名・フォルダ名などの個人の情報を書かない
