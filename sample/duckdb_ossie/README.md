# DuckDB Ossie サンプル

Linux AMD64 では、DuckDB 2.0.0 のコミュニティ拡張 Ossie を使用します。
依存関係はリポジトリルートの `pyproject.toml` で管理します。

```sh
cd sample/duckdb_ossie
uv sync --locked
uv run --locked main.py
uv run --locked query.py
```

`main.py` は `ossie_demo.duckdb` にテーブルを作成します。既存の DB に
テーブルがある場合は、再作成せず `query.py` を実行してください。
`query.py` の初回実行時はコミュニティ拡張のダウンロードにネットワーク接続が必要です。
生成 SQL と国別の売上が表示され、キャンセル済み注文を除いた結果は
JP が 300.00、US が 400.00 になります。手書きの集計 SQL は `check.sql` にあります。

## duckdb-cliを使う

ディレクトリを変更します。

```bash
cd sample/duckdb_ossie
```

DuckDB CLIを実行します。

```bash
uvx --from 'duckdb-cli==2.0.0' duckdb ossie_demo.duckdb
```

