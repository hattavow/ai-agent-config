# issue-planner の worktree 作成フロー削除と `claude --worktree` への移行

## Context

Claude Code が `claude --worktree`（`-w`）フラグで git worktree をネイティブサポートするようになった。
これにより issue-planner が手動で worktree を作成する必要がなくなったため、そのフローを削除し、
`claude -w` を使った新しい開発フローをドキュメントに反映する。

## 変更対象ファイル

### 1. `.claude/commands/issue-planner.md`

- **Step 5「Worktree を作成する」(82-91行目) を削除**
- **Step 6「計画ファイルを出力する」(93-103行目) を簡略化** → 新 Step 5 に繰り上げ
  - `../worktrees/{repo-name}/issue-{number}/plans/issue-{number}.md` → `plans/issue-{イシュー番号}.md`（カレントディレクトリ）
  - worktree パスへの言及をすべて削除
- **Step 7 → Step 6** に繰り上げ

### 2. `.claude/commands/issue-implementer.md`

- **前提条件 (12-16行目) を更新**
  - `../worktrees/{repo-name}/issue-{number}` への固定パス参照を削除
  - `feature/issue-{number}` の固定ブランチ名を削除
  - `claude --worktree`（`-w`）で起動した worktree 内での実行を前提とする記述に変更

### 3. `.claude/README.md`

- **フロー図 (33行目)**: `Git Worktree作成` を `claude -w 起動` に変更
- **「1. Issue から計画を作成」(40-51行目)**: `claude -w` での起動手順を追加、worktree/ブランチ作成の記述を削除
- **「2. 計画に基づいて実装」(53-59行目)**: 「worktree 内に移動して実行」→ 同じ worktree セッション内で実行する旨に変更
- **「3. Worktree のクリーンアップ」(67-78行目)**: `git worktree list` → `git worktree remove` の汎用的な手順に変更
- **実践例 (80-100行目)**: `claude -w` から始まる新フローの例に書き換え

### 4. `.claude/settings.json`

- **変更なし** — `git worktree add/list` の権限は他の用途でも使えるため維持

## 実装ステップ

1. `issue-planner.md` の Step 5-7 を書き換え（Step 5 削除、Step 6 簡略化、Step 7 繰り上げ）
2. `issue-implementer.md` の前提条件を更新
3. `README.md` の開発フロー説明全体を新フローに合わせて更新

## 検証方法

- 各 `.md` ファイルを読み直し、`../worktrees/` への参照が残っていないことを確認
- issue-planner のステップ番号が連番（1-6）になっていることを確認
- README の実践例が `claude -w` → `/issue-planner` → `/issue-implementer` の流れになっていることを確認
