---
name: generate
description: profile.yml を読んで、有効モジュールから 専用CLAUDE.md とフォルダを生成する（dry-run→承認→書き込み）
---

# /generate — 環境生成（generator）

`/onboard` が作った `profile.yml` を読み、選ばれた機能だけで専用環境を組み立てる。

## 入力
- `profile.yml`（os / project_dir / language / tone / core / optional / personal）

## 手順
1. `profile.yml` を読む。無ければ「先に /onboard を実行して」と促す
2. **出力 CLAUDE.md を組み立てる**
   - `templates/CLAUDE.base.md` を先頭に置く
   - `core/*` は常に追記。`optional.*` / `personal.*` は `true` のものだけ
   - 各モジュールの `core/<name>/module.md` または `modules/<name>/module.md` の「## ルール」節を順に追記
   - 自動実行が要るモジュールは、`os` に応じて **Mac=launchd / Windows=Task Scheduler** の記述に出し分け
3. **作成フォルダを集める**（各 module.md の「## フォルダ」節）
4. **dry-run（必須）**: 「作成 / 変更されるファイル・フォルダ」を一覧＋差分で提示し、承認を求める
5. 承認後のみ書き込む。**安全な書き込み手順**: 一時ファイルに書く→内容検証→既存は `.bak` にバックアップ→atomic rename で置換→失敗したらロールバック。既存があれば**上書きせず差分マージ**
6. 完了したら「入れた機能」を一覧で報告

## 原則
- **承認なしに書かない** / 秘密情報は扱わない（`.env` は本人が手で入れる）
- **冪等**：再実行しても壊れない（差分だけ適用）
- テンプレ未整備のモジュールが選ばれていたら、dry-run で**警告として明示**し「今は入らない（順次追加予定）」と伝える（黙ってスキップしない）
