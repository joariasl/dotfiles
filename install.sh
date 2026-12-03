#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly SCRIPT_DIR
export SCRIPT_DIR

source "${SCRIPT_DIR}/lib/logging.sh"

# Detect OS
case "$(uname -s)" in
  Darwin) export OS="macos" ;;
  Linux)  export OS="linux" ;;
  *)      logging::error "Unsupported OS: $(uname -s)"; exit 1 ;;
esac

# Detect Arch
ARCH="$(uname -m)"
case "$ARCH" in
  x86_64|amd64)  ARCH="amd64" ;;
  arm64|aarch64) ARCH="arm64" ;;
esac
export ARCH

# Detect Distro
export DISTRO=""
export DISTRO_LIKE=""
if [[ "$OS" == "linux" && -f /etc/os-release ]]; then
  . /etc/os-release
  export DISTRO="$ID"
  export DISTRO_LIKE="${ID_LIKE:-$ID}"
fi

logging::info "Setting up Dotfiles: ${OS}${DISTRO:+ (${DISTRO})}"

# Detect Package Manager
if command -v brew >/dev/null 2>&1; then
  export PKG_MANAGER="brew"
elif command -v apt-get >/dev/null 2>&1; then
  export PKG_MANAGER="apt"
elif command -v dnf >/dev/null 2>&1; then
  export PKG_MANAGER="dnf"
elif command -v pacman >/dev/null 2>&1; then
  export PKG_MANAGER="pacman"
elif command -v apk >/dev/null 2>&1; then
  export PKG_MANAGER="apk"
else
  export PKG_MANAGER=""
fi

# Backup previous Dotfiles if those exists
logging::info "Backing up previous Dotfiles"
"${SCRIPT_DIR}/setup/backup.sh"

if [[ "$OS" == "macos" && "$PKG_MANAGER" == "brew" ]]; then
  logging::info "Installing Homebrew packages"
  "${SCRIPT_DIR}/setup/homebrew.sh"
elif [[ "$OS" == "linux" ]]; then
  logging::info "Installing ${PKG_MANAGER} dependencies"
  "${SCRIPT_DIR}/setup/linux.sh"
fi

logging::info "Configuring ZSH"
"${SCRIPT_DIR}/setup/zsh.sh"

export PATH="$HOME/.local/bin:$PATH"

logging::info "Installing mise"
"${SCRIPT_DIR}/setup/mise.sh"

logging::info "Installing Starship"
"${SCRIPT_DIR}/setup/starship.sh"

logging::info "Configuring Git"
"${SCRIPT_DIR}/setup/git.sh"
