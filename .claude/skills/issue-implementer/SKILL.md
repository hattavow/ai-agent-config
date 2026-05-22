---
name: issue-implementer
description: Based on the provided plan file, orchestrate the implementation from coding to pull request creation.
argument-hint: [plan file path]
---

実装計画ファイル $ARGUMENTS に基づき、実装から PR 作成までをオーケストレーションします。
適切なサブエージェントを選択して以下の順で実装してください。あなたが直接コードを書いたりドキュメントを修正することはありません。

## 前提条件

- `/issue-planner` で作成された計画ファイル（`plans/issue-{番号}.md`）が存在すること
- 引数として計画ファイルのパスを指定すること（例: `/issue-implementer plans/issue-123.md`）
- **worktree上で実行されること**: `claude --worktree`（`-w`）で起動した worktree 内で実行してください
  - worktree は `main` ブランチの最新状態から分岐したブランチ上で動作している前提です

## 手順

### 1. 計画ファイルを読み込む

指定された計画ファイルを Read ツールで読み込み、実装内容を把握してください。

### 2. 実装を行う

implementation-executor エージェント（Task ツールで subagent_type=implementation-executor）を使用して、計画に沿ってコードを実装してください。

### 3. コードレビューを行う

code-review-feedback エージェント（Task ツールで subagent_type=code-review-feedback）を使用して、実装したコードのレビューを行ってください。

### 4. 必要に応じてステップ 2 と 3 を繰り返す

レビューで指摘された問題があれば、implementation-executor で修正し、再度レビューを行ってください。

### 5. プルリクエストを作成する

以下の優先順位に従って PR を作成してください：

1. **プロジェクト固有の PR スキルを優先**: 現在のリポジトリの `.claude/skills/` に PR 作成に関するスキル（例: `pr-creator`, `create-pr` など）が存在する場合、そちらを優先して使用してください。
2. **pr-creator スキルを使用**: プロジェクト固有のスキルが存在しない場合は、`pr-creator` スキルを使用してください。

### 6. 完了を通知する

実装内容の概要とプルリクエストのリンクをユーザーに通知してください。
レビューで指摘され、修正された内容も簡潔にまとめて伝えてください。
