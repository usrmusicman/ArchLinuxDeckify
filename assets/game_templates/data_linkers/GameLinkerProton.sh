#!/usr/bin/env bash
set -euo pipefail

# This changes the directory to where the scrpt is run
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

# Default source directories
SOURCE_GAME="Game"
SOURCE_CONFIG="Config"

GAME_DIR="${SCRIPT_DIR}/${SOURCE_GAME}"
CONFIG_DIR="${SCRIPT_DIR}/${SOURCE_CONFIG}"

# Default prefix directories
PREFIX_ROOT="/path/to/prefix/folder"
PFX_DIR="${PREFIX_ROOT}/pfx"
PREFIX_USERS_DIR="${PFX_DIR}/drive_c/users/steamuser"

# Default proton link directory
PREFIX_CONFIG_DEST="${PREFIX_USERS_DIR}/AppData/Local/GameName"
PREFIX_GAME_DEST="${PREFIX_USERS_DIR}/AppData/Roaming/GameName"

# Link generation logic
require_non_empty() {
  local var_name="$1"
  local var_val="$2"
  if [[ -z "${var_val}" ]]; then
    printf 'Error: %s is empty.\n' "${var_name}" >&2
    exit 1
  fi
}

require_non_empty "SCRIPT_DIR" "${SCRIPT_DIR}"
require_non_empty "SOURCE_GAME" "${SOURCE_GAME}"
require_non_empty "SOURCE_CONFIG" "${SOURCE_CONFIG}"
require_non_empty "GAME_DIR" "${GAME_DIR}"
require_non_empty "CONFIG_DIR" "${CONFIG_DIR}"
require_non_empty "PREFIX_CONFIG_DEST" "${PREFIX_CONFIG_DEST}"
require_non_empty "PREFIX_GAME_DEST" "${PREFIX_GAME_DEST}"

mkdir -p -- \
  "${CONFIG_DIR}" \
  "${GAME_DIR}" \
  "${PFX_DIR}" \
  "$(dirname -- "${PREFIX_CONFIG_DEST}")" \
  "$(dirname -- "${PREFIX_GAME_DEST}")"

ln -sfn -- "${CONFIG_DIR}" "${PREFIX_CONFIG_DEST}"
ln -sfn -- "${GAME_DIR}" "${PREFIX_GAME_DEST}"
