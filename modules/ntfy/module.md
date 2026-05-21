---
module: ntfy
group: optional
os: all
installs: CLAUDE.md ルール（携帯通知）＋ .env の NTFY_TOPIC
requires: .env に NTFY_TOPIC を設定（本人が手で入れる）
---

## ルール
### 携帯通知（ntfy）
- 緊急TODO・完了報告・障害アラートを携帯へ送る
- 送信は `text/plain` + 本文に日本語（JSON形式・X-Titleヘッダーは使わない）
- 通知トピックは `.env` の `NTFY_TOPIC` から読む（チャットに貼らない）
- 送信は**タイムアウト＋最大リトライ**付き。短時間の重複は抑制キーで抑える
- **送信失敗は黙らせない**: ローカルログに残す（障害アラートが消えないように）
