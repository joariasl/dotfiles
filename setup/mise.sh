#!/usr/bin/env bash
set -euo pipefail

if ! command -v mise >/dev/null 2>&1 && [[ ! -x "$HOME/.local/bin/mise" ]]; then
  curl -fsSL https://mise.run | sh
  "$HOME/.local/bin/mise" --version
fi

stow -v -R --no-folding -d "$SCRIPT_DIR" -t "$HOME" mise
mise install
