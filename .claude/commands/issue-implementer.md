---
description: Based on the provided plan file, orchestrate the implementation from coding to pull request creation.
argument-hint: [plan file path]
model: sonnet
---

実装計画ファイル $ARGUMENTS に基づき、実装から PR 作成までをオーケストレーションします。
適切なサブエージェントを選択して以下の順で実装してください。あなたが直接コードを書いたりドキュメントを修正することはありません。

## 前提条件

- `/issue-planner` で作成された計画ファイル（`.claude/plans/issue-{番号}.md`）が存在すること
- 引数として計画ファイルのパスを指定すること（例: `/issue-implementer .claude/plans/issue-123.md`）
- **worktree上で実行されること**: `/issue-planner` で作成されたworktree内（`../worktrees/{repo-name}/issue-{number}`）で実行する必要があります
  - worktreeは `feature/issue-{number}` ブランチ上で動作しています
  - `main` ブランチの最新状態から分岐しています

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

pr-creator エージェント（Task ツールで subagent_type=pr-creator）を使用して、プルリクエストを作成してください。

### 6. 完了を通知する

実装内容の概要とプルリクエストのリンクをユーザーに通知してください。
