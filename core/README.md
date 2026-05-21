# core/ — 🟢 マスト機能（最初から入る）

オンボーディングで**外せない**、秘書OSの土台。`profile.core` は常に `true`。

| モジュール | 役割 |
|---|---|
| `secretary` | 窓口・TODO・notes・引き継ぎ（handoff）・セッション記録 |
| `briefing` | 朝のブリーフィング（予定/タスク/ニュース集約） |
| `night_batch` | 夜間バッチ自走（処理・翌日TODO生成）※Mac=launchd / Win=Task Scheduler |
| `task_hygiene` | 完了タスクの自動整理・優先度づけ |
| `model_routing` | モデル使い分け（Haiku / Sonnet / Opus） |
| `guardrails` | シークレット保護・capacity管理（安全ライン） |

各モジュールの実体テンプレは、generator がこの配下から組み立てます（順次拡充）。
