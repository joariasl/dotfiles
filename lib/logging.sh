# Utilities library to stdout and stderr logs
[[ -n "${_LIB_LOGGING_LOADED:-}" ]] && return 0
readonly _LIB_LOGGING_LOADED=1

readonly COLOR_RED='\033[0;31m'
readonly COLOR_YELLOW='\033[1;33m'
readonly COLOR_GREEN='\033[0;32m'
readonly COLOR_NC='\033[0m'

logging::info() {
  printf '%b[%s]%b %s\n' "${COLOR_GREEN}" "${LOG_TAG:-dotfiles}" "${COLOR_NC}" "$*"
}

logging::warn() {
  printf '%b[%s]%b %s\n' "${COLOR_YELLOW}" "${LOG_TAG:-dotfiles}" "${COLOR_NC}" "$*"
}

logging::error() {
  printf '%b[%s]%b %s\n' "${COLOR_RED}" "${LOG_TAG:-dotfiles}" "${COLOR_NC}" "$*" >&2
}
