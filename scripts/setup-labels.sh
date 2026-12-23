#!/usr/bin/env bash
# Idempotently create or update the 6 factory:* workflow labels in GitHub.
set -euo pipefail

# shellcheck source=scripts/lib/common.sh
source "$(dirname "$0")/lib/common.sh"
cd "$REPO_ROOT"
require_cmd gh

labels=(
  "factory:ready|0E8A16|Waiting for the factory to pick it up"
  "factory:running|1D76DB|The factory is building"
  "factory:waiting|FBCA04|The factory asked a question; reply to continue"
  "factory:review|5319E7|Pull request open; approve it and the factory merges it"
  "factory:failed|D93F0B|No version passed the checks after three attempts"
  "factory:rejected|D4C5F9|Closed: the factory cannot build this"
)

for entry in "${labels[@]}"; do
  IFS='|' read -r name color desc <<<"$entry"
  gh label create "$name" --color "$color" --description "$desc" --force
  info "synced label $name"
done
