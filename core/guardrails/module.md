---
module: guardrails
group: core
os: all
installs: CLAUDE.md ルール ＋ secrets-scan フック（任意）
---

## ルール
### 安全ガードレール
- **秘密情報**（API鍵・トークン）は `.env` に置き、`.gitignore` 必須。チャット/Slack/スクショ/クラウド同期に貼らない
- **金銭・公開・削除など不可逆操作**は事前確認する
- API直叩き・大量消費（容量を食う処理）は事前承認
- コミット前に「鍵が混ざっていないか」を点検する（`git diff` を確認）

## フォルダ
- .secretary-os/hooks
