#!/usr/bin/env bash
set -euo pipefail

# This changes the directory to where the scrpt is run
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

# Default source directories
SOURCE_GAME="Game"
SOURCE_CONFIG="Config"

GAME_DIR="${SCRIPT_DIR}/${SOURCE_GAME}"
CONFIG_DIR="${SCRIPT_DIR}/${SOURCE_CONFIG}"

CONFIG_HOME_PATH="${HOME}/.config"
DATA_HOME_PATH="${HOME}/.local/share"

# Default Linux link directory
DEST_CONFIG="GameName"
DEST_GAME="GameName"

DEST_CONFIG_DIR="${DEST_CONFIG_DIR:-${CONFIG_HOME_PATH}/${DEST_CONFIG}}"
DEST_GAME_DIR="${DEST_GAME_DIR:-${DATA_HOME_PATH}/${DEST_GAME}}"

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
require_non_empty "DEST_CONFIG_DIR" "${DEST_CONFIG_DIR}"
require_non_empty "DEST_GAME_DIR" "${DEST_GAME_DIR}"

mkdir -p -- \
  "${CONFIG_DIR}" \
  "${GAME_DIR}" \
  "$(dirname -- "${DEST_CONFIG_DIR}")" \
  "$(dirname -- "${DEST_GAME_DIR}")"

if [[ -L "${DEST_CONFIG_DIR}" ]]; then
  rm -f -- "${DEST_CONFIG_DIR}"
fi
ln -sfn -- "${CONFIG_DIR}" "${DEST_CONFIG_DIR}"

if [[ -L "${DEST_GAME_DIR}" ]]; then
  rm -f -- "${DEST_GAME_DIR}"
fi
ln -sfn -- "${GAME_DIR}" "${DEST_GAME_DIR}"
