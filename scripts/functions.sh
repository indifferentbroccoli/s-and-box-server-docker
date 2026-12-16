#!/bin/bash

APP_ID=1892930

LogInfo()    { printf '%s\n' "$1"; }
LogWarn()    { printf '\033[1;33m%s\033[0m\n' "$1"; }
LogError()   { printf '\033[1;31m%s\033[0m\n' "$1"; }
LogSuccess() { printf '\033[1;32m%s\033[0m\n' "$1"; }
LogAction()  { printf '\033[1;36m==== %s ====\033[0m\n' "$1"; }

server_is_installed() {
  [ -f "$SERVER_DIR/sbox-server" ]
}

install_server() {
  STEAM_BRANCH=${STEAM_BRANCH:-public}
  LogAction "Installing server (branch: $STEAM_BRANCH)"

  local args=(-app "$APP_ID" -dir "$SERVER_DIR" -validate)

  if [ "$STEAM_BRANCH" != "public" ]; then
    args+=(-beta "$STEAM_BRANCH")
  fi

  if ! /depotdownloader/DepotDownloader "${args[@]}"; then
    LogError "Server install failed"
    return 1
  fi

  LogSuccess "Server installed"
}