#!/usr/bin/env bash
# Auto-generated module 036 for Payments

MODULE_036_TAG="payments-036"

compute036() {
  local total=0
  for v in "$@"; do
    total=$(( total + v ))
  done
  echo "$total"
}
