#!/usr/bin/env bash
set -euo pipefail

config_dir="${CODEX_HOME:-$HOME/.codex}"
config="$config_dir/config.toml"
mkdir -p "$config_dir"
umask 077
touch "$config"
tmp=$(mktemp "$config_dir/config.toml.XXXXXX")
trap 'rm -f "$tmp"' EXIT

# Claude と同じ順序。コンテキスト使用率の隣にトークン数を追加。
status_line='status_line = ["current-dir", "git-branch", "model", "context-used", "used-tokens", "five-hour-limit", "weekly-limit"]'

# 個人設定を維持し、[tui] の status_line だけ更新する。
awk -v setting="$status_line" '
    skipping {
        if ($0 ~ /\]/) skipping = 0
        next
    }
    /^[[:space:]]*\[/ {
        in_tui = ($0 ~ /^[[:space:]]*\[tui\][[:space:]]*(#.*)?$/)
        print
        if (in_tui) {
            print setting
            found = 1
        }
        next
    }
    in_tui && /^[[:space:]]*status_line[[:space:]]*=/ {
        if ($0 ~ /\[/ && $0 !~ /\]/) skipping = 1
        next
    }
    { print }
    END {
        if (!found) {
            print "\n[tui]"
            print setting
        }
    }
' "$config" > "$tmp"

if ! cmp -s "$config" "$tmp"; then
    cp -p "$config" "$config.statusline-backup"
    cat "$tmp" > "$config"
fi
printf 'Configured Codex statusline: %s\n' "$config"
