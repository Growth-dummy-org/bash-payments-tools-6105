#!/usr/bin/env bash
# extra: export Payments items to stdout, sorted

set -u
DATA_DIR=${DATA_DIR:-/tmp/payments}

sort "$DATA_DIR/items.txt" 2>/dev/null
