#!/bin/sh
# 配布用 zip を dist/ に作成する。
#   - desktop-link-launcher-<ver>.zip       : 納品物一式（README・拡張機能・テスト）
#   - desktop-link-launcher-<ver>-store.zip : Chrome Web Store / Edge Add-ons アップロード用（manifest がルート）
set -eu
cd "$(dirname "$0")/.."
VER=$(node -p "JSON.parse(require('fs').readFileSync('extension/manifest.json','utf8')).version")
NAME=desktop-link-launcher-$VER
rm -rf dist && mkdir -p dist/stage/$NAME
cp -R README.md README_jp.md LICENSE PRIVACY.md package.json assets store-assets store-listing extension test scripts dist/stage/$NAME/
(cd dist/stage && zip -qrX ../$NAME.zip $NAME -x '*.DS_Store')
(cd extension && zip -qrX ../dist/$NAME-store.zip . -x '*.DS_Store')
rm -rf dist/stage
ls -l dist
