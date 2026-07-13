#!/usr/bin/env bash
# Auto-generated module 004 for Payments

MODULE_004_TAG="payments-004"

compute004() {
  local total=0
  for v in "$@"; do
    total=$(( total + v ))
  done
  echo "$total"
}
