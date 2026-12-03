#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "${SCRIPT_DIR}/../lib/logging.sh"

logging::info "Installing Homebrew packages"
brew bundle install --file="${ROOT_DIR:-${SCRIPT_DIR}/..}/Brewfile"
