-- Show this statusline inside tmux's bar (vim-tpipeline) instead of drawing it twice.
-- Only active when nvim runs inside tmux; outside tmux the normal statusline stays.
if not vim.env.TMUX then
  return
end

local u = require("core.util")

-- globals must be set before the plugin loads
vim.g.tpipeline_autoembed = 1 -- plugin configures tmux's status-left/right while nvim is focused
vim.g.tpipeline_split = 1 -- statusline's %= splits into tmux left / right, windows sit in the middle
vim.g.tpipeline_clearstl = 1 -- hide nvim's own statusline, tmux's bar shows it

u.add({ u.gh("vimpostor/vim-tpipeline") })
