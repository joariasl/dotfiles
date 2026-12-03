#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "${SCRIPT_DIR}/../lib/logging.sh"

if ! command -v starship >/dev/null 2>&1 && [[ ! -x "/usr/local/bin/starship" ]]; then
  logging::info "Installing Starship using its installer"
  if ! curl -fsS https://starship.rs/install.sh | sh -s -- -y; then
    logging::error "Starship's installer failed; trying mise instead."
  fi
fi

if ! command -v starship >/dev/null 2>&1; then
  if command -v mise >/dev/null 2>&1; then
    logging::info "Installing Starship using mise"
    mise use -g starship
  else
    logging::error "Unable to install Starship: neither its installer nor mise is available."
    exit 1
  fi
fi
