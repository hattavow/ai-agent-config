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
| Claude Code     | ✅ 対応中  | `.claude/`       | Agents, Commands, Settings, CLAUDE.md を含む |
| その他          | 🔜 予定    | -                | 他のエージェントツールも追加予定  |

## Claude Code

### セットアップ

#### 前提条件

- Claude Code がインストールされていること
  - https://code.claude.com/docs/ja/setup
- `~/.claude` ディレクトリが存在すること
- **[gh CLI](https://cli.github.com/)** がインストールされていること
  - Claude による Issue の取得・PR 作成に使用します。インストール後、`gh auth login` で認証してください。
- （オプション）**[Codex プラグイン](https://github.com/openai/codex-plugin-cc)** が導入されていること
  - 高リスク変更（レビューレベル L2）で、別系統のモデルによる敵対的レビューに使用します。未導入でもフローは動作し、その場合は自動的に L1 相当へ降格します。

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

### 開発フロー

セットアップ完了後、Claude Code を使用した開発は [.claude/README.md](.claude/README.md) を参照してください。

## 注意事項

- Windows では管理者権限でシンボリックリンクを作成する必要がある場合があります
- WSL 環境での使用を推奨します
- リポジトリを移動した場合は `./init.sh` を再実行してください
