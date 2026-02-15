#!/bin/bash
# dotfiles セットアップスクリプト
# シンボリックリンクを作成して設定ファイルを配置する

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

link_file() {
    local src="$1"
    local dst="$2"

    if [ -L "$dst" ]; then
        echo "  既にリンク済み: $dst"
    elif [ -e "$dst" ]; then
        echo "  バックアップ: $dst -> ${dst}.bak"
        mv "$dst" "${dst}.bak"
        ln -s "$src" "$dst"
        echo "  リンク作成: $dst -> $src"
    else
        ln -s "$src" "$dst"
        echo "  リンク作成: $dst -> $src"
    fi
}

echo "=== dotfiles セットアップ ==="
link_file "$DOTFILES_DIR/CLAUDE.md" "$HOME/CLAUDE.md"
echo "=== 完了 ==="