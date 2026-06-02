#!/usr/bin/env bash
set -euo pipefail

missing=0

while IFS= read -r file; do
  case "$file" in
    ./AGENTS.md|./.codex/*|./10-file-naming/90-downloaded/*) continue ;;
  esac

  if [[ "$file" == *.zh.md ]]; then
    pair="${file%.zh.md}.en.md"
  elif [[ "$file" == *.en.md ]]; then
    pair="${file%.en.md}.zh.md"
  else
    continue
  fi

  if [[ ! -f "$pair" ]]; then
    echo "missing pair: $file -> $pair"
    missing=1
  fi
done < <(find . -maxdepth 5 -type f -name '*.md' | sort)

exit "$missing"

