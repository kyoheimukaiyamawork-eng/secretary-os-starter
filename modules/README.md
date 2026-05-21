# modules/ — ⚪ 任意機能（選んだ分だけ入る）

`/onboard` の「はい / いいえ」で `true` にしたものだけ、generator が組み込みます。
一覧・各機能の効率（時短効果）は **[../onboarding-map.html](../onboarding-map.html)** を参照。

> **v0.1 実装状況**: テンプレ実体があるのは `codex_consult` と `ntfy`。他は順次追加（generator は未整備モジュールを dry-run で警告します）。

| モジュール | 役割 |
|---|---|
| `codex_consult` | 第二秘書Codex合議（/consult・実装前チェック・デプロイ前レビュー） |
| `statusline` | モデル/使用量/残量を常時表示 |
| `ntfy` | 携帯通知（緊急TODO・完了・障害） |
| `voice_input` | 音声入力→清書（Mac=Dictation / Win=Win+H） |
| `dept_engineering` | 開発（アプリ構築・GitHub・案件管理） |
| `dept_finance` | 経理（請求書・経費・確定申告） |
| `dept_marketing` | マーケ/発信（note・X・ニュース監視） |
| `dept_career` | キャリア（転職・面接対策・職務経歴） |
| `dept_condition` | コンディション管理 |
| `night_learning` | ナイト学習（会話から学習・英語デイリー） |
| `knowledge_vault` | ナレッジvault（Obsidian/MOC自動生成） |
| `vps_24h` | VPS 24h稼働 |
| `mail_auto` | メール自動化（下書き・整理） |
| `notion_sync` | Notion連携（情報の正本同期） |
| `dashboard` | ダッシュボード/可視化 |
| `quality_check` | 品質/健全性チェック（週次） |

🔒 個人的（既定OFF）: `trading_bot`（実損失リスク）/ `autonomous_day`
