#!/usr/bin/env bash
set -euo pipefail

missing=0

while IFS= read -r file; do
  if [[ "$file" == *.zh.md ]]; then
    if ! rg -q '## 阅读导航' "$file"; then
      echo "missing reading navigation: $file"
      missing=1
    fi
    if ! rg -q '## 自测问题' "$file"; then
      echo "missing self-check questions: $file"
      missing=1
    fi
  elif [[ "$file" == *.en.md ]]; then
    if ! rg -q '## Reading Navigation' "$file"; then
      echo "missing reading navigation: $file"
      missing=1
    fi
    if ! rg -q '## Self-Check Questions' "$file"; then
      echo "missing self-check questions: $file"
      missing=1
    fi
  fi
done < <(find . -maxdepth 5 -type f \( -name '*.zh.md' -o -name '*.en.md' \) | sort)

exit "$missing"

