#!/bin/bash
source /home/steam/server/functions.sh

LogAction "Moving to $SERVER_DIR"
cd "$SERVER_DIR" || exit 1

args=(
    +game "${GAME_PACKAGE:-facepunch.sandbox}" "${GAME_MAP:-facepunch.flatgrass}"
    +hostname "${SERVER_NAME:-Indifferent Broccoli S&Box Server}"
)

[[ -n "${SERVER_PORT:-}" ]] && args+=(+port "$SERVER_PORT")
[[ -n "${QUERY_PORT:-}"  ]] && args+=(+net_query_port "$QUERY_PORT")
[[ -n "${MAX_PLAYERS:-}" ]] && args+=(+maxplayers "$MAX_PLAYERS")
[[ -n "$WORKSHOP_COLLECTION" ]] && args+=(+host_workshop_collection "$WORKSHOP_COLLECTION")
[[ "${LOCAL_HTTP:-false}" = true ]] && args+=(-allowlocalhttp)

LogAction "Starting server"
LogInfo "Arguments: ${args[*]}"

[[ -n "$SERVER_TOKEN" ]] && args+=(+net_game_server_token "$SERVER_TOKEN")

exec ./sbox-server "${args[@]}"