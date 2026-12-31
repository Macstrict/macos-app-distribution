#!/bin/bash
# GitHub Pages デプロイスクリプト
# public/ の変更（DMG 含む）をコミットして origin main にプッシュする。

set -euo pipefail

cd "$(dirname "$0")/.."

if git diff --quiet && git diff --cached --quiet && [ -z "$(git ls-files --others --exclude-standard public/)" ]; then
  echo "変更はありません。"
  exit 0
fi

git add public/
git commit -m "Update distribution assets"
git push origin main
echo "✅ GitHub Pages への反映を開始しました: https://macstrict.github.io/macos-app-distribution/"
