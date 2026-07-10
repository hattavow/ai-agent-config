#!/usr/bin/env bash

set -euo pipefail

# 定数定義
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$HOME/.claude"

# ヘルパー関数
log() {
    echo "[INFO] $*"
}

warn() {
    echo "[WARN] $*" >&2
}

error() {
    echo "[ERROR] $*" >&2
    exit 1
}

link_file() {
    local src="$1"
    local dst="$2"

    # 既存のシンボリックリンクが正しい場合はスキップ
    if [[ -L "$dst" ]] && [[ "$(readlink "$dst")" == "$src" ]]; then
        log "Symlink already correct: $dst"
        return 0
    fi

    # ファイルが既に存在する場合は警告してスキップ
    if [[ -e "$dst" ]]; then
        warn "File already exists, skipping: $dst"
        return 0
    fi

    # シンボリックリンク作成
    log "Creating symlink: $dst -> $src"
    ln -s "$src" "$dst"
}

copy_if_not_exists() {
    local src="$1"
    local dst="$2"

    if [[ -f "$dst" ]]; then
        log "File already exists, skipping: $dst"
        return 0
    fi

    log "Copying $src to $dst"
    cp "$src" "$dst"
}

# メイン処理
main() {
    log "Starting Claude Code configuration setup"

    # ~/.claude ディレクトリが存在することを確認
    if [[ ! -d "$TARGET_DIR" ]]; then
        error "$HOME/.claude directory does not exist. Please install Claude Code first."
    fi

    # agents ディレクトリの作成
    mkdir -p "$TARGET_DIR/agents"

    # agents 内の各ファイルをシンボリックリンク
    log "Setting up agents..."
    for file in "$REPO_DIR/.claude/agents"/*.md; do
        if [[ -f "$file" ]]; then
            filename=$(basename "$file")
            link_file "$file" "$TARGET_DIR/agents/$filename"
        fi
    done

    # skills ディレクトリの作成
    mkdir -p "$TARGET_DIR/skills"

    # skills 内の各ディレクトリをシンボリックリンク
    log "Setting up skills..."
    for dir in "$REPO_DIR/.claude/skills"/*/; do
        if [[ -d "$dir" ]]; then
            dirname=$(basename "$dir")
            link_file "$dir" "$TARGET_DIR/skills/$dirname"
        fi
    done

    # hooks ディレクトリの作成
    mkdir -p "$TARGET_DIR/hooks"

    # hooks ディレクトリのコピー（存在しない場合のみ）
    log "Setting up hooks..."
    for file in "$REPO_DIR/.claude/hooks"/*.sh; do
        if [[ -f "$file" ]]; then
            filename=$(basename "$file")
            copy_if_not_exists "$file" "$TARGET_DIR/hooks/$filename"
        fi
    done

    # settings.json のコピー（存在しない場合のみ）
    log "Setting up settings.json..."
    copy_if_not_exists "$REPO_DIR/.claude/settings.json" "$TARGET_DIR/settings.json"

    # CLAUDE.md のコピー（存在しない場合のみ）
    log "Setting up CLAUDE.md..."
    copy_if_not_exists "$REPO_DIR/.claude/CLAUDE.md" "$TARGET_DIR/CLAUDE.md"

    echo
    log "Setup completed successfully!"
    log "Next steps:"
    log "1. Review ~/.claude/settings.json and customize if needed"
    log "2. Test Claude Code agents: claude --help"
}

# 実行
main
