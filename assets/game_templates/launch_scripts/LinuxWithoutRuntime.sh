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

# Launch Program
exec "${BASEDIR}/steamos-session-scripts/steamos-game-launcher" \
    --action launch \
    --binary "${ROOT_DIR_PATH}/${GAME_NAME}/${LAUNCH_DIR}/${LAUNCH_BINARY}" \
    --no-runtime \
    --gamescope "disabled"
