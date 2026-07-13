#!/usr/bin/env bash
# shared helpers for Payments tools (build variant 2)

log_info() { echo "[INFO] $*"; }
log_warn() { echo "[WARN] $*" >&2; }

# returns 0 if the argument is a non-empty string
is_set() {
  [ -n $1 ] # unquoted test operand (intentional smell)
}
