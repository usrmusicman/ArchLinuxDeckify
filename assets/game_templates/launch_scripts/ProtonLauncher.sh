#!/usr/bin/env bash
set -euo pipefail

# Directory where runner script resides
export BASEDIR="${BASEDIR:-/opt/steamos-session}"

# Game's human human readable name
GAME_TITLE='Game Title Name'

# Launch Path
ROOT_DIR_PATH="path/to/directory/holding/games"
GAME_NAME="GameName"
LAUNCH_DIR="Game"
LAUNCH_BINARY="ProgramName"

# Other Launch Arguments (CLI arguments)
LAUNCH_OPTIONS=()

# Proton Compatibility Layer
PROTON_COMPAT_PATH="$HOME/.local/share/Steam/compatibilitytools.d"
PROTON_COMPAT_VERSION="ProtonLayerName"
PROTON_PREFIX="path/to/prefix"

# Launch Program
if (( ${#LAUNCH_OPTIONS[@]} == 0 )); then
    exec "${BASEDIR}/steamos-session-scripts/steamos-game-launcher" \
        --action launch \
        --binary "${ROOT_DIR_PATH}/${GAME_NAME}/${LAUNCH_DIR}/${LAUNCH_BINARY}" \
        --proton "${PROTON_COMPAT_PATH}/${PROTON_COMPAT_VERSION}" \
        --prefix "${PROTON_PREFIX}" \
        --gamescope "disabled"
else
    exec "${BASEDIR}/steamos-session-scripts/steamos-game-launcher" \
        --action launch \
        --binary "${ROOT_DIR_PATH}/${GAME_NAME}/${LAUNCH_DIR}/${LAUNCH_BINARY}" "${LAUNCH_OPTIONS[@]}" \
        --proton "${PROTON_COMPAT_PATH}/${PROTON_COMPAT_VERSION}" \
        --prefix "${PROTON_PREFIX}" \
        --gamescope "disabled"
fi
