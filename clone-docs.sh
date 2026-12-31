#!/bin/sh
set -eu

revision=$(node -p 'require("./docs-source.json").revision')

git init duckdb-web
git -C duckdb-web fetch --depth 1 https://github.com/duckdb/duckdb-web.git "$revision"
git -C duckdb-web checkout --detach FETCH_HEAD
