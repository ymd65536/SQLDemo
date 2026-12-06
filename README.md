# SQLからいろんなデータ形式に変換する練習

## Overview

このリポジトリでは、SQLから取得したデータをさまざまなデータ形式（Parquet、JSONL、Avro）に変換する練習を行います。

## SQLite

[SQLite ノートブック](sample/sqlite/sqlite.ipynb) の最初のセルで `sqlite3` CLI をインストールします。
Dev Container の Debian Bookworm 環境を対象とし、このインストールには Debian 公式リポジトリのみを使用します。
Yarn などの第三者リポジトリの署名鍵エラーに影響されず、署名検証やシステムのリポジトリ設定は変更しません。
