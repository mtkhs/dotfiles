# Python ルール

- Linter/Formatter は ruff
- ソースは `src/<パッケージ名>/`、依存は `pyproject.toml` と `uv.lock`
- 関数の引数と戻り値に型ヒントを付ける。`list[str]`・`X | None` の書き方を使う
- docstring は Google スタイル（`Args:` は `arg1 (str): ...`、`Returns:` は `bool: ...`）
- コメントは簡潔な英語で書く
- パッケージ内のモジュールは絶対インポートする（`from package.module import ClassName`）
- 定数は Enum でなくクラスで定義する（`class GraphType:` の下に `SPAM = 'spam'`）
