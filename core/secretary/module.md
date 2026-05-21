---
module: secretary
group: core
os: all
installs: secretary/ ワークスペース ＋ CLAUDE.md ルール
---

## ルール
### 秘書（窓口・記録・引き継ぎ）
- notes は `secretary/notes/YYYY-MM-DD.md`（1日1ファイル・決定/学び/メモ混在OK）
- todos は `secretary/todos/YYYY-MM-DD.md`
- 引き継ぎは `secretary/handoffs/YYYY-MM-DD.md`（**完了は消す・未完了は残す**）
- 同日ファイルが**なければ作成・あれば追記**（初回や日付変更後も必ず記録できるように）。作成に失敗したら黙らずエラーにする

## フォルダ
- secretary/notes
- secretary/todos
- secretary/handoffs
