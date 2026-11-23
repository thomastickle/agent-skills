#!/bin/sh
# Link every skill in this repository into Claude Code and Codex.
# Previews by default; pass --apply to create the links. Never replaces an existing path.
set -eu

repo=$(cd "$(dirname "$0")" && pwd)
apply=false
if [ "${1:-}" = "--apply" ]; then
    apply=true
elif [ $# -gt 0 ]; then
    echo "usage: $0 [--apply]" >&2
    exit 2
fi

conflicts=0
for skill in "$repo"/skills/*/; do
    name=$(basename "$skill")
    source="$repo/skills/$name"
    for target_dir in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
        target="$target_dir/$name"
        if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
            echo "already linked: $target"
        elif [ -e "$target" ] || [ -L "$target" ]; then
            echo "CONFLICT, left alone: $target" >&2
            conflicts=1
        elif [ "$apply" = true ]; then
            mkdir -p "$target_dir"
            ln -s "$source" "$target"
            echo "linked: $target -> $source"
        else
            echo "would link: $target -> $source"
        fi
    done
done

if [ "$apply" = false ]; then
    echo "Preview only. Run '$0 --apply' to create the links."
fi
exit "$conflicts"
