#!/usr/bin/env bash
# 從 aerotrain-web 構建 App 版前端，複製到 www/，再同步進原生工程。
# 用法：WEB_DIR=../aerotrain-web API_BASE=https://你的服務器 npm run web
set -euo pipefail
cd "$(dirname "$0")/.."
WEB_DIR="${WEB_DIR:-../aerotrain-web}"
if [ ! -f "$WEB_DIR/client/package.json" ]; then
  echo "找不到網頁版倉庫：$WEB_DIR。請先克隆 aerotrain-web，或用 WEB_DIR 指定位置。" >&2
  exit 1
fi
(cd "$WEB_DIR" && npm ci && VITE_TARGET=app VITE_API_BASE="${API_BASE:-}" npm run build -w client)
rm -rf www
cp -R "$WEB_DIR/client/dist" www
git -C "$WEB_DIR" rev-parse --short HEAD > www/WEB_VERSION 2>/dev/null || true
npx cap sync android
echo "已更新 www/（網頁版 $(cat www/WEB_VERSION 2>/dev/null || echo 未知)）並同步到 Android 工程。"
