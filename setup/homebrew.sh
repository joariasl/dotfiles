#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "${SCRIPT_DIR}/../lib/logging.sh"

export HOMEBREW_BUNDLE_NO_UPGRADE="${HOMEBREW_BUNDLE_NO_UPGRADE-1}"

logging::info "Installing Homebrew packages"
brew bundle install --file="${ROOT_DIR:-${SCRIPT_DIR}/..}/Brewfile"
