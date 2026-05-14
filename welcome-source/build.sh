#!/usr/bin/env bash
# =============================================================
# ลงทุน Diary · AI 101 欢迎包重新生成脚本
# 使用 Playwright（Chromium）把 welcome.html 渲染成 ../Welcome.pdf。
# 可在任意目录运行；使用脚本相对路径。
# =============================================================
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HTML="$HERE/welcome.html"
OUT="$HERE/../Welcome.pdf"

if [ ! -f "$HTML" ]; then
  echo "ERROR: $HTML not found" >&2
  exit 1
fi

# 让 Playwright 能从全局安装的 npm 模块中被解析。
if command -v npm >/dev/null 2>&1; then
  NPM_GLOBAL_ROOT="$(npm root -g 2>/dev/null || true)"
  if [ -n "$NPM_GLOBAL_ROOT" ]; then
    export NODE_PATH="${NODE_PATH:-}${NODE_PATH:+:}$NPM_GLOBAL_ROOT"
  fi
fi

# 优先使用 Playwright（对中文字体的支持最好）。
if node -e "require('playwright')" >/dev/null 2>&1; then
  echo "[build] 正在用 Playwright Chromium 渲染..."
  node "$HERE/render.js" "$HTML" "$OUT"
elif [ -x "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" ]; then
  echo "[build] 正在用无头 Chrome 渲染（备用方案）..."
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
    --headless \
    --disable-gpu \
    --no-pdf-header-footer \
    --print-to-pdf="$OUT" \
    --print-to-pdf-no-header \
    --virtual-time-budget=10000 \
    "file://$HTML"
else
  echo "ERROR: 没有可用的渲染器（请全局安装 playwright 或安装 Google Chrome）" >&2
  exit 1
fi

echo "[build] 完成 -> $OUT"
ls -lh "$OUT"
