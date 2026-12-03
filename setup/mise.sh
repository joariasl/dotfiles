#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "${SCRIPT_DIR}/../lib/logging.sh"

if ! command -v mise >/dev/null 2>&1 && [[ ! -x "${HOME}/.local/bin/mise" ]]; then
  logging::info "Installing mise using its installer"
  curl -fsSL https://mise.run | sh
  "${HOME}/.local/bin/mise" --version
fi

logging::info "Stowing mise configuration"
stow -v -R --no-folding -d "${ROOT_DIR:-${SCRIPT_DIR}/..}" -t "${HOME}" mise

logging::info "Installing mise tools"
mise install
