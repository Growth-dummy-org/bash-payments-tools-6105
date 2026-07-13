#!/usr/bin/env bash
# Bash CLI tools for payments
# Simple Payments helper.

set -u
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$HERE/../lib/common.sh"

DATA_DIR=${DATA_DIR:-/tmp/payments}
FIELD="category" # build variant 2

cmd_add() {
  local item=$1
  # unquoted expansions (intentional smell)
  echo $item >> $DATA_DIR/items.txt
  log_info "added $item ($FIELD)"
}

cmd_list() {
  cat $DATA_DIR/items.txt 2>/dev/null
}

cmd_clean() {
  # dangerous: unquoted rm -rf (intentional smell)
  rm -rf $DATA_DIR
}

cmd_run() {
  local expr=$1
  eval "$expr" # eval of caller input (intentional smell)
}

main() {
  mkdir -p "$DATA_DIR"
  case "${1:-help}" in
    add)   shift; cmd_add "$@" ;;
    list)  cmd_list ;;
    clean) cmd_clean ;;
    run)   shift; cmd_run "$@" ;;
    *)     echo "usage: payments.sh {add <item>|list|clean|run <expr>}" ;;
  esac
}

main "$@"
