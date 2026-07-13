#!/usr/bin/env bash
# Auto-generated module 002 for Payments

MODULE_002_TAG="payments-002"

compute002() {
  local total=0
  for v in "$@"; do
    total=$(( total + v ))
  done
  echo "$total"
}
