#!/bin/sh
# Called by tmux alert-bell hook: macOS notification naming the window that rang.
# $1 = "session:index name"
osascript -e 'on run argv' -e 'display notification (item 1 of argv) with title "omp needs you" sound name "Glass"' -e 'end run' "$1" >/dev/null 2>&1
