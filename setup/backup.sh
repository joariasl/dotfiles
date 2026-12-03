#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "${SCRIPT_DIR}/../lib/logging.sh"

timestamp="$(date +%Y-%m-%d_%H-%M-%S)"

files_to_backup=(
  "${HOME}/.zshrc"
  "${HOME}/.config/mise/config.toml"
)

logging::info "Backing up previous Dotfiles"
for file in "${files_to_backup[@]}"; do
  if [[ -f "${file}" ]]; then
    cp "${file}" "${file}-bak-${timestamp}"
  fi
done
