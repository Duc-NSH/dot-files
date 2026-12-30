#!/bin/sh
# Called by tmux alert-bell hook: macOS notification naming the window that rang.
# $1 = "session:index name", $2 = clients attached to that session, $3 = 1 when it is the session's current window
# Silent only for the window on screen: current window of an attached session, with WezTerm in front.
if [ "${2:-0}" -gt 0 ] && [ "${3:-0}" = 1 ]; then
  case "$(lsappinfo info -only name "$(lsappinfo front)")" in *'"WezTerm"'*) exit 0 ;; esac
fi
osascript -e 'on run argv' -e 'display notification (item 1 of argv) with title "omp needs you" sound name "Glass"' -e 'end run' "$1" >/dev/null 2>&1
