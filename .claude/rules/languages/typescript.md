---
paths:
  - "**/*.{ts,tsx,mts,cts}"
---

# TypeScript ルール

- `any` 型を使わない。外から届く値は `unknown` で受け、型を確かめてから使う
- 小さなプロジェクトでも、最初からモノレポの枠を作る（後から分けると、全体を直すことになるため）。workspace 機能（pnpm・yarn など）を使い、`packages/` の下を `frontend/`・`backend/`・`shared/`（共通の型定義・ユーティリティ）に分ける
- パッケージ内の構造と書き方は、プロジェクトの既存コードに合わせる。新規なら次を参考に、適した形を選ぶ
  - Frontend（React/Next.js）：`src/` の下に `components/ui/`（共通）・`components/features/`（機能別）・`lib/`・`hooks/`・`types/`・`app/`
  - Backend（Node.js）：`src/` の下に `routes/`・`controllers/`・`services/`・`models/`・`middlewares/`・`utils/`
