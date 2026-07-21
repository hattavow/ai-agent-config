# Claude Code Development Workflow

このリポジトリで管理している Claude Code のサブエージェントとスキルを利用した開発フローについて説明します。

## 管理されているファイル

### Agents (サブエージェント)

| ファイル                     | 説明                                           |
| ---------------------------- | ---------------------------------------------- |
| `code-review-feedback.md`    | コードレビューと改善提案を行うサブエージェント |
| `implementation-executor.md` | 計画に基づいて実装を実行するサブエージェント   |

### Skills (スキル)

| ディレクトリ          | 説明                                             |
| --------------------- | ------------------------------------------------ |
| `issue-planner/`      | GitHub Issue を分析して実装計画を作成            |
| `issue-implementer/`  | 計画ファイルに基づいて実装から PR 作成までを実行 |
| `pr-creator/`         | プルリクエストを作成                             |
| `unit-test-design/`   | 単体テストの設計方針（振る舞いベース・古典派・AAA・命名規則） |

### 単体テスト設計方針 (`unit-test-design`)

単体テストのテストケースを設計・実装・レビューするときに参照するスキルです。方針を1箇所に置き、計画・実装・レビューのどの局面でも同じ物差しを使うことを意図しています。

サブエージェントは親の会話コンテキストを引き継がないため、各局面から明示的に参照させています。

| 局面     | 参照元                       | タイミング                             |
| -------- | ---------------------------- | -------------------------------------- |
| 計画     | `issue-planner`              | テスト計画を書く前に必ず参照           |
| 実装     | `implementation-executor`    | テストコードを書く・変更するときに必ず参照 |
| レビュー | `code-review-feedback`       | テストコードの差分が含まれる場合に必ず参照 |

このスキルは**単独でも呼び出されます**。上記のフローを経由しない場面（既存テストのレビュー、テストの追加実装など）でも、テストを扱う作業であれば自動的に読み込まれます。

### Hooks

| ファイル          | 説明                                                     |
| ----------------- | -------------------------------------------------------- |
| `notification.sh` | タスク完了や入力待ちの際に音とデスクトップ通知で知らせる |

**依存関係**: Linux では pipewire (`pw-play` コマンド) と libnotify-bin (`notify-send` コマンド) がインストールされている必要があります。

## 開発フロー

```
claude --worktree で起動 → GitHub Issue → 実装計画作成 → コード実装 → コードレビュー → PR作成
```

**Git Worktree を活用**: `claude --worktree`（`-w`）で起動することで、各 Issue ごとに独立した worktree 内で作業できます。複数のタスクを並行して進めることが可能です。

## 基本的な使い方

### 1. worktree で Claude Code を起動する

```bash
claude --worktree
# または
claude -w
# worktree 名を指定することも可能
claude --worktree issue-123
```

Issue ごとに独立した worktree が自動で作成され、その中で Claude Code が起動します。

### 2. Issue から計画を作成（Plan mode で実行）

Plan mode で起動してから実行してください：

```bash
/issue-planner https://github.com/owner/repo/issues/123
```

以下を自動で実行します：

- **Issue 分析**: Issue の内容を分析して実装計画を生成
- **計画保存**: `plans/*.md` に実装計画を保存

計画が承認されたら、コンテキストをクリアします：

```bash
/clear
```

### 3. 計画に基づいて実装から PR 作成まで実行

```bash
/issue-implementer plans/plan-file-name.md
```

サブエージェントを用いて、以下を自動で実行します：

- コード実装
- コードレビュー
- 修正（必要に応じて）
- PR 作成

### 4. Worktree のクリーンアップ

worktree セッションを終了すると、Claude が自動で処理します：

- **変更なし**: worktree とブランチが自動削除されます
- **変更・コミットあり**: 保持するか削除するかを確認されます（削除するとコミットされていない変更もすべて破棄されます）

セッション外で手動クリーンアップする場合は `git worktree remove <path>` を使用してください。

## 実践例

```
あなた: claude -w

(worktree 内で Claude Code が起動、Plan mode で実行)
あなた: /issue-planner https://github.com/myteam/myapp/issues/42

Claude: Issue #42 を分析しています...
        実装計画を作成しました。
        ファイル: plans/plan-file-name.md

(計画を確認・承認後、コンテキストをクリア)
あなた: /clear

あなた: /issue-implementer plans/plan-file-name.md

Claude: 実装を開始します...
        [実装 → レビュー → 修正 → PR作成]
        PR: https://github.com/myteam/myapp/pull/145

(セッションを終了すると、Claude が worktree のクリーンアップを自動処理)
```

## 個別エージェントの活用

カスタムコマンドを使わず、個別のエージェントを直接使うこともできます：

```
# 実装のみ
この計画に従って実装してください
[計画の内容を貼り付け]

# コードレビューのみ
先ほど実装した機能をレビューしてください

# PR作成のみ
Issue #42 の実装が完了したので、PRを作成してください
```

## カスタマイズ

### 個人用の設定変更

`~/.claude/settings.json` と `~/.claude/hooks/` は Git 管理外なので、自由にカスタマイズできます。

### チーム共有の設定変更

Agents や Skills を更新する場合：

1. このリポジトリで変更をコミット
2. チームメンバーが `git pull` するだけで反映されます（シンボリックリンクのため）

## トラブルシューティング

### シンボリックリンクが機能しない

```bash
# 手動でリンクを確認
ls -la ~/.claude/agents/
ls -la ~/.claude/skills/

# リンクを再作成
cd ~/workspace/crankoo/ai-agent-config
./init.sh
```

### 既存ファイルとの競合

init.sh は既存のファイルを上書きしません。既存ファイルがある場合は警告が表示されます。

```bash
# 既存ファイルを削除してからリンクを作成
rm ~/.claude/agents/code-review-feedback.md
./init.sh
```

### 設定をリセット

```bash
# すべてのシンボリックリンクを削除してやり直し
rm ~/.claude/agents/*.md
rm -r ~/.claude/skills/*
./init.sh
```
