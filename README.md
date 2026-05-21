# secretary-os-starter

## ⚡ 受け取った人へ — 最短3ステップ
1. `git clone https://github.com/kyoheimukaiyamawork-eng/secretary-os-starter.git && cd secretary-os-starter`
2. **Windows**: PowerShell で `./install.ps1` ／ **Mac**: `bash install.sh`
3. `claude` を起動 → `/login` → チャットで `/onboard`（質問に「はい/いいえ」で答えるだけ）

> これだけで自分仕様の秘書OSが立ち上がります。全体像は [`onboarding-map.html`](./onboarding-map.html) を参照。

---

Cursor + Claude Code + Codex(ChatGPT) + Notion で動く **AI秘書OS** を、受け取った人が **自分仕様で立ち上げる** ためのスターターキット。

受け取った人は `/onboard` で「**はい / いいえ**」を選ぶだけ。
**マスト機能（コア）は最初から同梱**されていて、任意機能は選んだ分だけ入ります。

> 全体像と「各機能の効率（時短効果）」は **[onboarding-map.html](./onboarding-map.html)** をブラウザで開いてください。

## 5分で始める
1. **CLI を入れる**
   - macOS: `bash install.sh`
   - Windows(PowerShell): `./install.ps1`
2. **起動**: `claude`（初回は `/login` で Claude Max/Pro にログイン）
3. **オンボーディング**: チャットで `/onboard`（25項目を はい/いいえ）
4. **反映**: generator が **dry-run（差分プレビュー）** を見せる → 承認 → 専用環境が完成

## 何が入る？
- 🟢 **コア（マスト・最初から）**: 秘書 / 朝ブリーフィング / 夜間自走 / タスク自動整理 / モデル使い分け / 安全ガードレール
- ⚪ **任意（選んだ分だけ）**: Codex合議 / 通知 / 各部署 / 学習 / VPS / メール … 全25 → `onboarding-map.html`
- 🔒 **個人的（既定OFF）**: トレードbot / 自律デー

## 中身（このリポジトリ）
```
secretary-os-starter/
├─ README.md            ← これ（使い方）
├─ CLAUDE.md            ← 秘書OSの基本ルール＝コンテキスト（必読）
├─ onboarding-map.html  ← 全25機能と効率の設計図（絵）
├─ install.sh / .ps1    ← Mac / Windows のCLI導入
├─ .env.example         ← 秘密情報テンプレ（鍵は入っていない）
├─ profile.example.yml  ← オンボーディング回答の例
├─ core/                ← 🟢 マスト機能（最初から入る）
├─ modules/             ← ⚪ 任意機能（選んだ分だけ）
└─ skills/onboard.md    ← /onboard の中身
```

## クロスプラットフォーム
**Mac / Windows 両対応。** OSはオンボーディングで聞き、コマンドや自動実行（Mac=launchd / Windows=Task Scheduler）を出し分けます。

## 秘密情報について
このリポジトリに鍵は一切入っていません。`.env.example` をコピーして自分の `.env` を作ってください（`.gitignore` 済み）。**鍵をチャット・Slack・スクショに貼らないこと。**
