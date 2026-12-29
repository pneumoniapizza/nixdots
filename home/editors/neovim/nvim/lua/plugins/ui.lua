-- picker, explorer, dashboard, notifications, which-key, terminal
local u = require("core.util")

u.add({
  u.gh("echasnovski/mini.nvim"), -- pairs/surround/ai in editor.lua
  u.gh("folke/snacks.nvim"),
  u.gh("folke/which-key.nvim"),
})

-- No Nerd Font needed: every plugin icon below is turned off or plain Unicode.

-- dashboard ---------------------------------------------------------------
-- No logo: a greeting + date, your keys, recent files, projects. Colours come
-- from the colorscheme's own groups (Statement = primary, Function = tertiary).
local function fg_of(group)
  return vim.api.nvim_get_hl(0, { name = group, link = false }).fg or 0xffffff
end

local function set_hl()
  vim.api.nvim_set_hl(0, "DashGreeting", { fg = fg_of("Title"), bold = true })
  vim.api.nvim_set_hl(0, "DashDim", { fg = fg_of("Comment") })
end
set_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_hl })

local function greeting()
  local h = tonumber(os.date("%H"))
  if h < 5 then
    return "still up?"
  elseif h < 12 then
    return "good morning"
  elseif h < 18 then
    return "good afternoon"
  end
  return "good evening"
end

local function plugin_count()
  local ok, plugins = pcall(vim.pack.get)
  return ok and #plugins or 0
end

local function sections()
  return {
    function()
      return {
        { align = "center", text = { { greeting(), hl = "DashGreeting" } } },
        { align = "center", padding = 2, text = { { os.date("%A, %d %B"):lower(), hl = "DashDim" } } },
      }
    end,
    { section = "keys", padding = 2 },
    { title = "recent", section = "recent_files", limit = 5, indent = 2, padding = 1 },
    { title = "projects", section = "projects", limit = 4, indent = 2, padding = 2 },
    function()
      local v = vim.version()
      local info = ("nvim %d.%d.%d  ·  %d plugins"):format(v.major, v.minor, v.patch, plugin_count())
      return { { align = "center", text = { { info, hl = "DashDim" } } } }
    end,
  }
end

require("snacks").setup({
  bigfile = { enabled = true },
  quickfile = { enabled = true },
  input = { enabled = true, icon = "›" },
  notifier = {
    enabled = true,
    style = "compact",
    timeout = 3000,
    icons = { error = "●", warn = "●", info = "●", debug = "●", trace = "●" },
  },
  toggle = { icon = { enabled = "on ", disabled = "off " } },
  lazygit = { config = { gui = { nerdFontsVersion = "" } } },
  indent = {
    enabled = true,
    animate = { enabled = false },
    indent = { char = "│" },
    scope = { enabled = true, char = "│", underline = false },
  },
  zen = { enabled = true, toggles = { dim = false } },
  -- oil.nvim owns directory buffers (`nvim .`, `-`); the tree stays on SPC t t
  explorer = { enabled = true, replace_netrw = false },
  picker = {
    enabled = true,
    ui_select = true,
    prompt = "› ",
    icons = {
      files = { enabled = false },
      keymaps = { nowait = "! " },
      undo = { saved = "• " },
      ui = { live = "live " },
      git = { commit = "• ", added = "+", deleted = "-", ignored = "i", renamed = "»", unmerged = "!" },
      diagnostics = { Error = "● ", Warn = "● ", Hint = "● ", Info = "● " },
      lsp = { unavailable = "×", enabled = "● ", disabled = "○ ", attached = "● " },
      -- symbol pickers already print the name, so no kind glyphs
      kinds = (function()
        local kinds = {}
        for _, k in ipairs(vim.lsp.protocol.SymbolKind) do
          kinds[k] = ""
        end
        for _, k in ipairs({ "Control", "Collapsed", "Copilot", "Snippet", "Unknown", "Value", "Text" }) do
          kinds[k] = ""
        end
        return kinds
      end)(),
    },
    sources = {
      projects = {
        dev = { "~/projects", "~/dev", "~/dotfiles" },
        patterns = { ".git", "flake.nix", "Cargo.toml", "go.mod", "build.zig", "Makefile" },
      },
      explorer = { hidden = true, layout = { layout = { position = "left", width = 30 } } },
    },
    win = { input = { keys = { ["<Esc>"] = { "close", mode = { "n", "i" } } } } },
  },
  dashboard = {
    enabled = true,
    width = 48,
    formats = {
      icon = function()
        return { "", width = 0 }
      end,
    },
    preset = {
      keys = {
        { key = "f", desc = "find file", action = ":lua Snacks.dashboard.pick('files')" },
        { key = "g", desc = "grep", action = ":lua Snacks.dashboard.pick('live_grep')" },
        { key = "r", desc = "recent", action = ":lua Snacks.dashboard.pick('oldfiles')" },
        { key = "s", desc = "restore session", action = ":lua require('persistence').load()" },
        { key = "p", desc = "projects", action = ":lua Snacks.picker.projects()" },
        { key = "c", desc = "config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
        { key = "q", desc = "quit", action = ":qa" },
      },
    },
    sections = sections(),
  },
})

-- which-key (leader groups mirror the old emacs layout)
local wk = require("which-key")
wk.setup({ preset = "helix", delay = 300, icons = {
  mappings = false,
  separator = "›",
  keys = {
    Up = "up ", Down = "down ", Left = "left ", Right = "right ",
    C = "C-", M = "M-", D = "D-", S = "S-",
    CR = "enter ", Esc = "esc ", NL = "enter ", BS = "bksp ", Space = "space ", Tab = "tab ",
    ScrollWheelDown = "wheel-down ", ScrollWheelUp = "wheel-up ",
    F1 = "F1", F2 = "F2", F3 = "F3", F4 = "F4", F5 = "F5", F6 = "F6",
    F7 = "F7", F8 = "F8", F9 = "F9", F10 = "F10", F11 = "F11", F12 = "F12",
  },
}, win = { border = "rounded" } })
wk.add({
  { "<leader>b", group = "buffer" },
  { "<leader>w", group = "window" },
  { "<leader>d", group = "diagnostics" },
  { "<leader>f", group = "find" },
  { "<leader>t", group = "tree" },
  { "<leader>p", group = "projects" },
  { "<leader>g", group = "git" },
  { "<leader>l", group = "lsp" },
  { "<leader>m", group = "mode" },
  { "<leader>c", group = "compile" },
  { "<leader>o", group = "options" },
})

local map = vim.keymap.set

map("n", "<leader><space>", function() Snacks.picker.smart() end, { desc = "find file" })
map("n", "<leader>x", function() Snacks.picker.commands() end, { desc = "commands" })

map("n", "<leader>bb", function() Snacks.picker.buffers() end, { desc = "switch buffer" })
map("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "kill buffer" })

map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "file" })
map("n", "<leader>fg", function() Snacks.picker.grep() end, { desc = "grep" })
map("n", "<leader>fw", function() Snacks.picker.grep_word() end, { desc = "grep word" })
map("n", "<leader>fl", function() Snacks.picker.lines() end, { desc = "line" })
map("n", "<leader>fi", function() Snacks.picker.lsp_symbols() end, { desc = "symbols" })
map("n", "<leader>fr", function() Snacks.picker.recent() end, { desc = "recent" })
map("n", "<leader>fh", function() Snacks.picker.help() end, { desc = "help" })
map("n", "<leader>fk", function() Snacks.picker.keymaps() end, { desc = "keymaps" })

map("n", "<leader>pp", function() Snacks.picker.projects() end, { desc = "switch project" })

map("n", "<leader>tt", function() Snacks.explorer() end, { desc = "toggle tree" })
map("n", "<leader>tf", function() Snacks.explorer.reveal() end, { desc = "reveal current file" })

map("n", "<leader>gg", function() Snacks.lazygit() end, { desc = "lazygit" })
map("n", "<leader>gl", function() Snacks.picker.git_log() end, { desc = "log" })
map("n", "<leader>gb", function() Snacks.picker.git_branches() end, { desc = "branches" })
map("n", "<leader>gS", function() Snacks.picker.git_status() end, { desc = "status" })

map({ "n", "t" }, "<leader>'", function() Snacks.terminal() end, { desc = "terminal" })

map("n", "<leader>u", function()
  vim.cmd("packadd nvim.undotree | Undotree")
end, { desc = "undo tree" })

-- toggles (SPC o …)
Snacks.toggle.option("relativenumber", { name = "relative numbers" }):map("<leader>or")
Snacks.toggle.option("wrap", { name = "wrap" }):map("<leader>ow")
Snacks.toggle.diagnostics():map("<leader>od")
Snacks.toggle.inlay_hints():map("<leader>oh")
Snacks.toggle.indent():map("<leader>oi")
Snacks.toggle.zen():map("<leader>oz")
map("n", "<leader>oZ", function() Snacks.zen.zoom() end, { desc = "zoom window" })
Snacks.toggle({
  name = "transparent background",
  get = function() return vim.g.transparent == true end,
  set = function(on)
    vim.g.transparent = on
    vim.cmd.colorscheme("matugen")
  end,
}):map("<leader>ot")

-- bufferline (mini.tabline) ------------------------------------------------
-- S-h / S-l to move, SPC b d to close. Only shown with two or more buffers.
require("mini.tabline").setup({
  show_icons = false,
  set_vim_settings = false,
  format = function(buf, label)
    local dot = vim.bo[buf].modified and " •" or ""
    return "  " .. label .. dot .. "  "
  end,
})

local function toggle_tabline()
  vim.schedule(function()
    local n = #vim.fn.getbufinfo({ buflisted = 1 })
    vim.o.showtabline = n > 1 and 2 or 0
  end)
end
vim.api.nvim_create_autocmd({ "VimEnter", "BufAdd", "BufDelete", "BufWipeout", "BufEnter" }, {
  callback = toggle_tabline,
})
