#!/usr/bin/env bash
set -eu

root=$(cd "$(dirname "$0")/.." && pwd -P)
target=${HOME:?}/.agents/skills
mkdir -p "$target"
status=0

for file in "$root"/skills/*/SKILL.md; do
    [[ -f $file ]] || continue
    source_dir=${file%/*}
    link=$target/${source_dir##*/}
    if [[ -L $link && $link -ef $source_dir ]]; then
        echo "Already linked: $link"
    elif [[ -L $link || -e $link ]]; then
        echo "Conflict, left unchanged: $link" >&2
        status=1
    else
        ln -s "$source_dir" "$link"
        echo "Linked: $link"
    fi
done
exit "$status"
