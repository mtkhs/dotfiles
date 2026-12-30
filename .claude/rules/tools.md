# ツールのルール

| 用途 | 使う物 |
|---|---|
| ライブラリ・フレームワークの情報 | Context7 MCP |
| コード解析 | Serena MCP。シンボルは `find_symbol`、見つからない物と文字列は `search_for_pattern` |
| ブラウザ操作 | agent-browser。スクリーンショット・ネットワーク監視・複雑な遷移のデバッグなど、できない操作だけ Playwright MCP |

- Serena の起動（`check_onboarding_performed` → `activate_project`）は、コード作業に入る時だけ。「No source files found」が返ったら使わない。memories・構造・シンボル概要は、要る時だけ取る（シンボル概要はトークンが多い）
- ツールの有無は事前に調べず、使う時に無ければ、dotfiles リポジトリ直下の `install-requires.bash`（Linux / mac）か `install-requires.ps1`（Windows）の該当行だけを実行する（取り消せない操作の承認は省かない）。コマンドをドキュメントに写さない（実行されない写しは、ズレても気づけない）
- 裏方（subagent）は、自分の役で使えるツールだけを使い、足りなくても入れない
