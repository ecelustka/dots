-- Migrated from ~/.tmux.conf and ~/.config/ghostty/config.

-- tmux: the prefix is ctrl+b. Pressing it twice sends ctrl+b to the terminal.
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- tmux: tabs and splits
rex.bind("ctrl+b>c", "client.tab.new")
rex.bind("ctrl+b>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+b>shift+'", "pane.split", { direction = "down" })

-- tmux: pane focus
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })

-- Ghostty: word navigation. ESC f and ESC b are the keys alt+f and alt+b.
rex.bind("alt+right", "pane.send_key", { key = "alt+f" })
rex.bind("alt+left", "pane.send_key", { key = "alt+b" })

-- Ghostty: pane focus on cmd+alt+h/j/k/l, without the tmux prefix.
rex.bind("alt+cmd+h", "pane.focus", { direction = "left" })
rex.bind("alt+cmd+j", "pane.focus", { direction = "down" })
rex.bind("alt+cmd+k", "pane.focus", { direction = "up" })
rex.bind("alt+cmd+l", "pane.focus", { direction = "right" })

-- Ghostty: splits on cmd+d and cmd+shift+d, without the tmux prefix.
rex.bind("cmd+d", "pane.split", { direction = "right" })
rex.bind("shift+cmd+d", "pane.split", { direction = "down" })

-- Ghostty: app leader shortcuts. Each types "," and one character into the
-- focused terminal, for nvim, the shell, or fzf.
rex.action{
  name = "send_leader",
  title = "Send Leader Sequence",
  args = { key = "string" },
  run = function(ctx, args)
    local _, err = rex.block.call("com.superlogical.terminal", "write", { data = "," .. args.key })
    if err ~= nil then error(err, 0) end
  end,
}

rex.bind("cmd+p", "send_leader", { key = "p" })
rex.bind("shift+cmd+t", "send_leader", { key = "t" })
rex.bind("cmd+n", "send_leader", { key = "n" })
rex.bind("cmd+e", "send_leader", { key = "e" })
rex.bind("cmd+f", "send_leader", { key = "f" })
rex.bind("cmd+/", "send_leader", { key = "/" })
rex.bind("cmd+g", "send_leader", { key = "g" })
rex.bind("shift+cmd+w", "send_leader", { key = "w" })
rex.bind("alt+k", "send_leader", { key = "k" })
rex.bind("alt+j", "send_leader", { key = "j" })
