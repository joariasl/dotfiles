#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "${SCRIPT_DIR}/../lib/logging.sh"

SUDO=""
if [[ "${EUID:-$(id -u)}" -ne 0 ]] && command -v sudo >/dev/null 2>&1; then
  SUDO="sudo"
fi

STANDARD_PKGS=(stow fzf zsh)

logging::info "Installing standard packages for ${PKG_MANAGER}: ${STANDARD_PKGS[*]}"
case "${PKG_MANAGER}" in
  apt)
    DEBIAN_FRONTEND=noninteractive ${SUDO} apt-get update -qq
    DEBIAN_FRONTEND=noninteractive ${SUDO} apt-get install -y -qq \
      "${STANDARD_PKGS[@]}"
    ;;
  dnf)
    ${SUDO} dnf install -y -q \
      "${STANDARD_PKGS[@]}"
    ;;
  pacman)
    ${SUDO} pacman -Sy --noconfirm --needed \
      "${STANDARD_PKGS[@]}"
    ;;
  apk)
    ${SUDO} apk add --no-cache \
      "${STANDARD_PKGS[@]}"
    ;;
esac
