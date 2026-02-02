# AI Agent Configurations

チームで AI エージェントツールの設定を共有するためのリポジトリ

このリポジトリは、ユーザーグローバル（`~/.claude/` など）なエージェントやカスタムコマンドの設定を管理します。各プロジェクトごとに設定を繰り返し定義する必要がなく、一度設定すればすべてのプロジェクトで利用可能になります。

## Contributing

サブエージェントやコマンドの追加・改善提案は歓迎します。

1. ブランチを作成
2. 変更をコミット
3. プルリクエストを作成

## 対応エージェント

| AI エージェント | ステータス | 設定ディレクトリ | 備考                              |
| --------------- | ---------- | ---------------- | --------------------------------- |
| Claude Code     | ✅ 対応中  | `.claude/`       | Agents, Commands, Settings を含む |
| その他          | 🔜 予定    | -                | 他のエージェントツールも追加予定  |

## Claude Code

### 概要

このリポジトリには以下の Claude Code 設定が含まれています:

- **Agents**: コードレビュー、実装実行、PR 作成などのタスク用サブエージェント
- **Commands**: Issue の計画と実装をオーケストレーションするカスタムコマンド
- **Settings**: パーミッション設定のテンプレート

### セットアップ

#### 前提条件

- Claude Code がインストールされていること
  - https://code.claude.com/docs/ja/setup
- `~/.claude` ディレクトリが存在すること

#### インストール手順

1. リポジトリをクローン:

   ```bash
   git clone <repository-url> ~/workspace/crankoo/ai-agent-config
   cd ~/workspace/crankoo/ai-agent-config
   ```

2. セットアップスクリプトを実行:

   ```bash
   ./init.sh
   ```

3. (オプション) 設定をカスタマイズ:
   ```bash
   # 必要に応じて ~/.claude/settings.json を編集
   vi ~/.claude/settings.json
   ```

### 管理されるファイル

#### Agents (`~/.claude/agents/`)

| ファイル                     | 説明                                           |
| ---------------------------- | ---------------------------------------------- |
| `code-review-feedback.md`    | コードレビューと改善提案を行うサブエージェント |
| `implementation-executor.md` | 計画に基づいて実装を実行するサブエージェント   |
| `pr-creator.md`              | プルリクエストを作成するサブエージェント       |

これらは**個別ファイルごとにシンボリックリンク**で管理され、リポジトリの更新が自動的に反映されます。

#### Commands (`~/.claude/commands/`)

| ファイル               | 説明                                             |
| ---------------------- | ------------------------------------------------ |
| `issue-planner.md`     | GitHub Issue を分析して実装計画を作成            |
| `issue-implementer.md` | 計画ファイルに基づいて実装から PR 作成までを実行 |

これらも**個別ファイルごとにシンボリックリンク**で管理されます。

#### Settings (`~/.claude/settings.json`)

- `settings.json.template` をベースに**コピー**されます
- 既存の `settings.json` は上書きされません（個人のカスタマイズを保護）
- 必要に応じて手動で編集してください

### カスタマイズ

#### 個人用の設定変更

`~/.claude/settings.json` は Git 管理外なので、自由にカスタマイズできます:

```bash
# モデルを変更
# 許可するコマンドを追加/削除
# パーミッションモードを変更
```

#### チーム共有の設定変更

Agents や Commands を更新する場合:

1. このリポジトリで変更をコミット
2. チームメンバーが `git pull` するだけで反映されます（シンボリックリンクのため）

### トラブルシューティング

#### シンボリックリンクが機能しない

```bash
# 手動でリンクを確認
ls -la ~/.claude/agents/
ls -la ~/.claude/commands/

# リンクを再作成
./init.sh
```

#### 既存ファイルとの競合

init.sh は既存のファイルを上書きしません。既存ファイルがある場合は警告が表示されます。

```bash
# 既存ファイルを削除してからリンクを作成
rm ~/.claude/agents/code-review-feedback.md
./init.sh
```

#### 設定をリセット

```bash
# すべてのシンボリックリンクを削除してやり直し
rm ~/.claude/agents/*.md ~/.claude/commands/*.md
./init.sh
```

### ディレクトリ構造

```
ai-agent-config/
├── .claude/          # Claude Code 設定（Git管理）
│   ├── agents/       # サブエージェント定義
│   ├── commands/     # コマンド定義
│   └── settings.json.template  # 設定テンプレート
├── init.sh           # セットアップスクリプト
├── .gitignore
└── README.md         # このファイル

~/.claude/            # Claude Code ホームディレクトリ
├── agents/
│   ├── code-review-feedback.md       -> (シンボリックリンク)
│   ├── implementation-executor.md    -> (シンボリックリンク)
│   └── pr-creator.md                 -> (シンボリックリンク)
├── commands/
│   ├── issue-planner.md              -> (シンボリックリンク)
│   └── issue-implementer.md          -> (シンボリックリンク)
└── settings.json     # 個人用設定（Git管理外）
```

## 注意事項

- Windows では管理者権限でシンボリックリンクを作成する必要がある場合があります
- WSL 環境での使用を推奨します
- リポジトリを移動した場合は `./init.sh` を再実行してください
