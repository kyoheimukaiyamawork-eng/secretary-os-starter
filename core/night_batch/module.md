---
module: night_batch
group: core
os: all
installs: CLAUDE.md ルール ＋ 自動実行（OS別）
schedule: true
---

## ルール
### 夜間バッチ自走
- 夜間に「未完了タスクの整理・要約・翌日TODO生成」をまとめて処理する
- 夜間の自動実行は**必ずヘッドレス**（`claude -p --allowedTools ...`）
- 重い判断は翌朝マスターに回す。夜間は整理・要約・準備に徹する

## 自動実行（os で出し分け）
共通の必須要件: **絶対パス**で実行 / `cwd`(WorkingDirectory)明示 / 必要な環境変数(PATH等)明示 / **標準出力・標準エラーをログファイルへ** / **lockファイルで重複起動防止** / **最大実行時間(タイムアウト)** / 終了コードを見て**失敗を通知**（黙らせない）。
- **mac**: `~/Library/LaunchAgents/` に launchd plist（例: 毎日 02:30）。`WorkingDirectory`・`EnvironmentVariables`・`StandardOutPath`/`StandardErrorPath` を設定。`caffeinate -i` でスリープ抑止。lock で二重起動防止
- **windows**: タスク スケジューラ（トリガー=毎日02:30 / 操作=`claude -p ...`）。「前のインスタンス実行中なら開始しない」を有効化・ログ出力先指定・実行時間制限を設定
- 失敗時は通知（ntfy有効なら携帯へ／無効ならログに必ず残す）
