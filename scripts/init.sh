#!/bin/bash
set -uo pipefail
source /home/steam/server/functions.sh

CONSOLE_FIFO=/tmp/sbox-console
SHUTDOWN_TIMEOUT="${SHUTDOWN_TIMEOUT:-30}"

cat /branding

if [ ! -w "$SERVER_DIR" ]; then
  LogError "$SERVER_DIR is not writable by user $(id -u):$(id -g)"
  LogError "Give the folder you mounted to that user, e.g. sudo chown -R $(id -u):$(id -g) ./server-files"
  exit 1
fi

if [ "${UPDATE_ON_START:-false}" = "true" ] || ! server_is_installed; then
  if ! install_server; then
    server_is_installed || exit 1
    LogWarn "Update failed, starting the installed version"
  fi
else
  LogWarn "UPDATE_ON_START is false, skipping server update"
fi

if [[ -n "${WORKSHOP_IDS+x}" ]]; then
  LogAction "Adding Workshop IDs to json: $WORKSHOP_IDS"
  mkdir -p "$SERVER_DIR/config"
  ids=$(tr -s ', ' '\n' <<<"$WORKSHOP_IDS" | grep -E '^[0-9]+$' | paste -sd, -)
  printf '[%s]\n' "$ids" > "$SERVER_DIR/config/workshop.json"
fi

export LD_LIBRARY_PATH="$SERVER_DIR/bin/linuxsteamrt64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

rm -f "$CONSOLE_FIFO"
mkfifo "$CONSOLE_FIFO"
exec 3<>"$CONSOLE_FIFO"

STOPPING=
shutdown() {
  STOPPING=1
  echo "[entrypoint] Signal received, sending 'quit' to server..."
  echo quit >&3

  for ((i = 0; i < SHUTDOWN_TIMEOUT; i++)); do
    kill -0 "$SERVER_PID" 2>/dev/null || return
    sleep 1
  done

  echo "[entrypoint] Server still running after ${SHUTDOWN_TIMEOUT}s, sending SIGKILL"
  kill -KILL "$SERVER_PID" 2>/dev/null
}
trap shutdown TERM INT

./start.sh <&3 &
SERVER_PID=$!

wait "$SERVER_PID"
rc=$?

if [[ -n "$STOPPING" ]]; then
  wait "$SERVER_PID" 2>/dev/null
  rc=$?
fi

echo "[entrypoint] Server exited with code $rc"
exit "$rc"