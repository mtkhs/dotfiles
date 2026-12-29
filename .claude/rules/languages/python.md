---
paths:
  - "**/*.py"
---

# Python ルール

- Linter/Formatter は ruff
- ソースは `src/<パッケージ名>/`、依存は `requirements.txt`
- 関数の引数と戻り値に型ヒントを付ける。`typing`（`List`・`Dict`・`Optional`・`Tuple` など）を使う
- docstring は Google スタイル（`Args:` は `arg1 (str): ...`、`Returns:` は `bool: ...`）
- コメントは簡潔な英語で書く
- パッケージ内のモジュールは絶対インポートする（`from package.module import ClassName`）
- 定数は Enum でなくクラスで定義する（`class GraphType:` の下に `SPAM = 'spam'`）
- プロパティには `@property` を使う
