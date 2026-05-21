---
module: codex_consult
group: optional
os: all
installs: CLAUDE.md ルール（第二秘書Codex合議）
requires: codex CLI（install.sh / install.ps1 で導入済み）
---

## ルール
### 第二秘書（Codex）合議
- **開発 / キャリア / 仕事**の判断は、Claude単独で決めず Codex に壁打ちする
- 出力は3部構成で提示：①第一秘書（Claude）の案 ②第二秘書（Codex）の見解 ③統合最適解
- Codexに渡すのは**概要だけ**（コード全文は渡さない・プロンプトは小さく）
- 最終決定権は常にマスター。Codexに判断を委ねない
- 実装前は「落とし穴・別案」を、公開/本番反映前は「品質レビュー」を Codex に通す
