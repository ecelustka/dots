#!/bin/zsh
# Entry point for every Ghostty surface (window, tab, split): see ghostty/config.
#
# Reattach to a tmux session that no client is viewing (resume after closing
# a window); if every session is already on screen, start a new one. A new
# surface never attaches to a session another surface shows, so splits (e.g.
# terminal-browser's) don't mirror the pane they came from.
#
# Sessions left behind by closed windows are reused by the next surface, so
# they don't pile up. Falls back to plain zsh if tmux is missing or fails.

command -v tmux >/dev/null || exec zsh -l

# session_id ($N) instead of the name: names may contain spaces
free=$(tmux ls -F '#{session_attached} #{session_id}' 2>/dev/null |
  awk '$1 == 0 { print $2; exit }')

if [[ -n $free ]]; then
  tmux attach -t "$free" && exit
fi
tmux new-session || exec zsh -l
