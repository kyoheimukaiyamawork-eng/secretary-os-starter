#!/usr/bin/env bash
# secretary-os-starter — macOS / Linux セットアップ（CLI導入のみ）
set -euo pipefail
echo "== secretary-os-starter / macOS セットアップ =="

# 1) Node.js（Codex CLI などに必要）
if ! command -v node >/dev/null 2>&1; then
  echo "[1/3] Node を入れます"
  if command -v brew >/dev/null 2>&1; then
    brew install node
  else
    echo "  → Homebrew が無いので https://nodejs.org のLTSを入れてください"
  fi
else
  echo "[1/3] Node: 既にあり ($(node --version))"
fi

# 2) Claude Code（第一秘書）
if ! command -v claude >/dev/null 2>&1; then
  echo "[2/3] Claude Code を入れます"
  curl -fsSL https://claude.ai/install.sh | bash
  echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
  echo "  → 新しいターミナルで PATH が通ります"
else
  echo "[2/3] Claude Code: 既にあり"
fi

# 3) Codex（第二秘書）
if ! command -v codex >/dev/null 2>&1; then
  echo "[3/3] Codex を入れます"
  npm install -g @openai/codex
else
  echo "[3/3] Codex: 既にあり"
fi

echo ""
echo "✅ 完了。次の手順:"
echo "   1) 新しいターミナルを開く"
echo "   2) claude を起動 → /login（Claude Max / Pro）"
echo "   3) チャットで /onboard"
