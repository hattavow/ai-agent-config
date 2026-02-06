# Claude Code Development Workflow

このリポジトリで管理している Claude Code のサブエージェントとコマンドを利用した開発フローについて説明します。

## 管理されているファイル

### Agents (サブエージェント)

| ファイル                     | 説明                                           |
| ---------------------------- | ---------------------------------------------- |
| `code-review-feedback.md`    | コードレビューと改善提案を行うサブエージェント |
| `implementation-executor.md` | 計画に基づいて実装を実行するサブエージェント   |
| `pr-creator.md`              | プルリクエストを作成するサブエージェント       |

### Commands (カスタムコマンド)

| ファイル               | 説明                                             |
| ---------------------- | ------------------------------------------------ |
| `issue-planner.md`     | GitHub Issue を分析して実装計画を作成            |
| `issue-implementer.md` | 計画ファイルに基づいて実装から PR 作成までを実行 |

### Hooks

| ファイル          | 説明                                                     |
| ----------------- | -------------------------------------------------------- |
| `notification.sh` | タスク完了や入力待ちの際に音とデスクトップ通知で知らせる |

**依存関係**: Linux では pipewire (`pw-play` コマンド) と libnotify-bin (`notify-send` コマンド) がインストールされている必要があります。

## 開発フロー

```
GitHub Issue → Git Worktree作成 → 実装計画作成 → コード実装 → コードレビュー → PR作成
```

**Git Worktree を活用**: 各 Issue ごとに独立したworktreeで作業することで、複数のタスクを並行して進めることができます。

## 基本的な使い方

### 1. Issue から計画を作成

```bash
/issue-planner https://github.com/owner/repo/issues/123
```

以下を自動で実行します：

- **Git Worktree の作成**: `../worktrees/{repo-name}/issue-123` に独立した作業環境を作成
- **ブランチ作成**: `feature/issue-123` ブランチを作成
- **Issue 分析**: Issue の内容を分析して実装計画を生成
- **計画保存**: `.claude/plans/issue-123.md` に実装計画を保存（worktree上）

### 2. 計画に基づいて実装から PR 作成まで実行

```bash
/issue-implementer .claude/plans/issue-123.md
```

**注意**: 作成されたworktree内に移動して実行してください。

サブエージェントを用いて、以下を自動で実行します：

- コード実装
- コードレビュー
- 修正（必要に応じて）
- PR 作成

### 3. (必要に応じて) Worktree のクリーンアップ

Issueが完了したら、worktreeを削除できます：

```bash
# メインリポジトリに戻る
cd /path/to/main/repo

# worktreeを削除
git worktree remove ../worktrees/{repo-name}/issue-123
```

## 実践例

```
あなた: /issue-planner https://github.com/myteam/myapp/issues/42

Claude: Worktree を作成しています...
        ../worktrees/myapp/issue-42 に移動しました
        Issue #42 を分析しています...
        実装計画を作成しました。
        ファイル: .claude/plans/issue-42.md

(worktreeに移動して)
あなた: /issue-implementer .claude/plans/issue-42.md

Claude: 実装を開始します...
        [実装 → レビュー → 修正 → PR作成]
        PR: https://github.com/myteam/myapp/pull/145

(作業完了後、メインリポジトリで)
あなた: git worktree remove ../worktrees/myapp/issue-42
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

Agents や Commands を更新する場合：

1. このリポジトリで変更をコミット
2. チームメンバーが `git pull` するだけで反映されます（シンボリックリンクのため）

## トラブルシューティング

### シンボリックリンクが機能しない

```bash
# 手動でリンクを確認
ls -la ~/.claude/agents/
ls -la ~/.claude/commands/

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
rm ~/.claude/agents/*.md ~/.claude/commands/*.md
./init.sh
```
