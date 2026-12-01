#!/usr/bin/env bash
set -euo pipefail

timestamp="$(date +%Y-%m-%d_%H-%M-%S)"

files_to_backup=(
  "$HOME/.zshrc"
  "$HOME/.config/mise/config.toml"
)

for file in "${files_to_backup[@]}"; do
  if [[ -f "$file" ]]; then
    cp "$file" "${file}-bak-${timestamp}"
  fi
done
