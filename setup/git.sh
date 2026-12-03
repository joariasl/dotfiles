#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "${SCRIPT_DIR}/../lib/logging.sh"

logging::info "Stowing git configuration"
stow -v -R --no-folding -d "${ROOT_DIR:-${SCRIPT_DIR}/..}" -t "${HOME}" git

logging::info "Setting up global git configuration"
git config --global core.excludesFile "${HOME}/.gitignore_global"
