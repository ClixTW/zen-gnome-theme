#!/bin/bash
set -Eeuo pipefail

on_error() {
    local exit_code=$?
    echo ""
    echo "Error occurred (exit code: $exit_code)."
    read -p "Press Enter to exit..."
    exit "$exit_code"
}

trap on_error ERR

python ./gen_icons_css.py

