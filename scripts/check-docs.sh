#!/usr/bin/env bash
set -euo pipefail

echo "Checking language pairs..."
bash scripts/check-language-pairs.sh

echo "Checking navigation and self-check sections..."
bash scripts/check-navigation.sh

echo "Checking for stale underscore topic paths..."
if rg -n '10_file_naming|20_git_use|30_ai_use|40_project_maintenance|10_release|10_semantic_versioning|90_downloaded' . --glob '!scripts/check-docs.sh'; then
  echo "stale path found"
  exit 1
fi

echo "Checking for bare Chinese guide links..."
if rg -n '\]\([^)]*(01-basic-principles|02-file-and-folder-management|03-backup-and-sync|04-software-and-system|05-security-and-accounts|06-terminal-and-automation|99-checklist|01-default-rules|02-scenario-guide|03-special-characters|04-batch-renaming|10-web-link|01-daily-workflow|01-when-to-use-ai|02-context-and-prompts|03-ai-for-file-and-project-organization|04-ai-for-writing-and-summarizing|05-ai-for-code-terminal-and-automation|06-verification-and-privacy|01-writing-style|02-navigation-and-structure|03-ai-maintenance-skill|04-team-collaboration|05-review-checklist)\.md\)' . --glob '!scripts/check-docs.sh'; then
  echo "bare guide link found"
  exit 1
fi

echo "Documentation checks passed."
