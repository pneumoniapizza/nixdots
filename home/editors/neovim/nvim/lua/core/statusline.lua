local M = {}

local MODES = { "Normal", "Insert", "Visual", "Replace", "Command", "Terminal" }

local modes = {
  n = { "NORMAL", "Normal" },
  i = { "INSERT", "Insert" },
  v = { "VISUAL", "Visual" },
  V = { "V-LINE", "Visual" },
  ["\22"] = { "V-BLOCK", "Visual" },
  s = { "SELECT", "Visual" },
  S = { "S-LINE", "Visual" },
  R = { "REPLACE", "Replace" },
  c = { "COMMAND", "Command" },
  t = { "TERMINAL", "Terminal" },
  ["!"] = { "SHELL", "Terminal" },
}

local function get(group, attr)
  return vim.api.nvim_get_hl(0, { name = group, link = false })[attr]
end

local function setup_hl()
  -- transparent bar: bg NONE everywhere
  local dim = get("Comment", "fg")
  local body = get("StlBody", "fg") or get("Normal", "fg")
  vim.api.nvim_set_hl(0, "StatusLine", { bg = "NONE" })
  vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "NONE" })
  vim.api.nvim_set_hl(0, "FlatBody", { fg = body, bg = "NONE" })
  vim.api.nvim_set_hl(0, "FlatDim", { fg = dim, bg = "NONE" })
  vim.api.nvim_set_hl(0, "FlatWarn", { fg = get("StlWarn", "fg"), bg = "NONE", bold = true })
  for _, m in ipairs(MODES) do
    -- the matugen mode block's *background* becomes the text colour
    vim.api.nvim_set_hl(0, "FlatMode" .. m, { fg = get("StlMode" .. m, "bg"), bg = "NONE", bold = true })
  end
end
setup_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = setup_hl })

local function esc(s)
  return (s:gsub("%%", "%%%%"))
end

function M.render()
  local mode = vim.api.nvim_get_mode().mode
  local label, g = unpack(modes[mode:sub(1, 1)] or modes.n)
  local out = {}
  local function add(s)
    out[#out + 1] = s
  end

  add("%#FlatMode" .. g .. "# " .. label:lower() .. "  ")

  add("%#FlatDim#")
  local branch = vim.b.gitsigns_head
  if branch and branch ~= "" then
    add(esc(branch) .. "  ")
  end

  add("%#FlatBody#")
  if vim.bo.buftype == "terminal" then
    add("terminal")
  else
    add("%t")
    if vim.bo.modified then add(" %#FlatWarn#•%#FlatBody#") end
    if vim.bo.readonly or not vim.bo.modifiable then add(" [-]") end
  end

  add("%=")

  local reg = vim.fn.reg_recording()
  if reg ~= "" then add("%#FlatWarn#rec @" .. reg .. "  ") end

  for _, d in ipairs({ { "ERROR", "DiagnosticError" }, { "WARN", "DiagnosticWarn" } }) do
    local n = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity[d[1]] })
    if n > 0 then add("%#" .. d[2] .. "#● " .. n .. "  ") end
  end

  add("%#FlatDim#")
  local ft = vim.bo.filetype
  if ft ~= "" then add(esc(ft) .. "  ") end
  add("%l:%c  %p%% ")

  return table.concat(out)
end

vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
  callback = function()
    vim.schedule(function()
      vim.cmd.redrawstatus()
    end)
  end,
})

vim.o.statusline = "%{%v:lua.require'core.statusline'.render()%}"

return M
