# secretary-os-starter - Windows セットアップ (PowerShell / CLI導入のみ)
Write-Host "== secretary-os-starter / Windows セットアップ =="

# 1) Node.js
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  Write-Host "[1/3] Node を入れます (winget)"
  winget install OpenJS.NodeJS
} else {
  Write-Host "[1/3] Node: 既にあり ($(node --version))"
}

# 2) Claude Code (第一秘書)
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
  Write-Host "[2/3] Claude Code を入れます"
  irm https://claude.ai/install.ps1 | iex
} else {
  Write-Host "[2/3] Claude Code: 既にあり"
}

# 3) Codex (第二秘書)
if (-not (Get-Command codex -ErrorAction SilentlyContinue)) {
  Write-Host "[3/3] Codex を入れます"
  npm install -g '@openai/codex'
} else {
  Write-Host "[3/3] Codex: 既にあり"
}

Write-Host ""
Write-Host "完了。次の手順:"
Write-Host "  1) 新しい PowerShell を開く"
Write-Host "  2) claude を起動 -> /login (Claude Max / Pro)"
Write-Host "  3) チャットで /onboard"
