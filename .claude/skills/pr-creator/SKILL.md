---
name: pr-creator
description: "Use this skill when the user requests to create a pull request for a specified issue and implementation. Triggers when user says things like 'PRを作成してください', 'create a pull request', 'プルリクを出しましょう', 'PRを出す', after completing an implementation and needing to create a PR, or after committing changes. Make sure to use this skill whenever a pull request needs to be created, even if the user doesn't explicitly name the skill."
---

与えられたイシューと実装に対する、プルリクエストを作成します。

## 手順

1. PR が作成できる状態にあるのか確認する

   - ドキュメント更新の忘れがないか
   - 未コミットの変更がないか
     - Plan file を除く
     - 適切な粒度でコミットする
   - テスト (CI) が通過するか
     - 該当のテストコードが存在しない場合、確認不要とする。

2. 作成にふさわしくない状況だと判断される場合、修正案を示して終了します。そうでなければ PR を作成します。

   - PR タイトルは英語で簡潔に
   - PR 本文の内容は日本語で記載

3. 作成された PR の内容とリンクをユーザーに通知します。

## 成果物

- 作成された PR の URL
- PR のタイトルと概要
- 関連する Issue へのリンク（ある場合）

## Notes

- 関連する Issue がある場合、その Issue 番号を含めてください (e.g., `Closes #<number>`)
- GitHub Issue に追加のコメントが必要であれば、コメントを残しておいてください。

## ツール

- `gh`: GitHub リポジトリの操作

## ドキュメント

- `docs/`
- `README.md`
- `CONTRIBUTING.md`

## PR テンプレート例

```markdown
## Overview

[変更内容の概要]

## Related Issue

Closes #[issue-number]

## Changes

- [具体的な変更点]

## Testing

[テストについて補足があれば記載]

## Breaking Changes

[あれば記載]
```
