#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "${SCRIPT_DIR}/../lib/logging.sh"

# Set zsh as the default login shell if installed
# Run only inside a Coder workspace on Linux
if { [ "${CODER:-}" = "true" ] || [ -n "${CODER_WORKSPACE_ID:-}" ]; } && [ "$(uname -s)" = "Linux" ]; then
  if command -v zsh >/dev/null 2>&1; then
    ZSH_PATH="$(command -v zsh)"
    CURRENT_SHELL="$(getent passwd "${USER}" | cut -d: -f7)"

    if [ "${CURRENT_SHELL}" != "${ZSH_PATH}" ]; then
      logging::info "Changing default shell to ZSH for user ${USER}"
      sudo chsh -s "${ZSH_PATH}" "${USER}"
    fi
  fi
fi

logging::info "Stowing ZSH configuration"
stow -v -R --no-folding -d "${ROOT_DIR:-${SCRIPT_DIR}/..}" -t "${HOME}" zsh
