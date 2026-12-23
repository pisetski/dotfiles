#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR=$(pwd)
CONTAINER_DIR="/workspace$TARGET_DIR"

STDIN_FLAGS=
if [[ ! -t 0 ]]; then
  STDIN_FLAGS=-i
elif [[ -t 1 ]]; then
  STDIN_FLAGS=-it
fi

cd "$(dirname "$0")"
AGENTS_DIR=$(cd ../../agents && pwd)
docker build -t pi-sandbox -f Dockerfile . >&2
docker run --rm ${STDIN_FLAGS:+"$STDIN_FLAGS"} \
  --memory 4g \
  -e PI_HOST_TMUX="${TMUX:-}" \
  -v "$TARGET_DIR:$CONTAINER_DIR" \
  -w "$CONTAINER_DIR" \
  -v pi-agent-home:/root/.pi/agent \
  -v "$PWD/models.json:/root/.pi/agent/models.json:ro" \
  -v "$PWD/settings.json:/root/.pi/agent/settings.json:ro" \
  -v "$PWD/extensions:/root/.pi/agent/extensions:ro" \
  -v "$AGENTS_DIR/AGENTS.md:/root/.pi/agent/AGENTS.md:ro" \
  pi-sandbox pi "$@"
