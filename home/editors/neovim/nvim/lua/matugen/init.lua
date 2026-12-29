-- matugen colorscheme: the palette is generated into ~/.cache/matugen/nvim.lua
-- (run `matugen image ...`); the table below is only the fallback until then.
local M = {}

-- material-style roles (fallback values)
local palette = {
  primary = "#33859e",
  on_primary = "#0a0f14",
  primary_container = "#16323d",
  on_primary_container = "#33859e",
  secondary = "#26a98b",
  on_secondary = "#0a0f14",
  secondary_container = "#123d38",
  on_secondary_container = "#26a98b",
  tertiary = "#d26937",
  on_tertiary = "#0a0f14",
  tertiary_container = "#462a1e",
  on_tertiary_container = "#d26937",
  error = "#c33027",
  on_error = "#0a0f14",
  error_container = "#42191a",
  on_error_container = "#c33027",
  background = "#0a0f14",
  on_background = "#99d1ce",
  surface = "#0a0f14",
  on_surface = "#99d1ce",
  surface_variant = "#091f2e",
  on_surface_variant = "#599cab",
  outline = "#3e7786",
  outline_variant = "#0a3749",
  surface_dim = "#070b0f",
  surface_bright = "#0a3749",
  surface_container_lowest = "#070b0f",
  surface_container_low = "#11151c",
  surface_container = "#11151c",
  surface_container_high = "#091f2e",
  surface_container_highest = "#0a3749",

  -- raw hues, used where the three material accents aren't enough
  red = "#c33027",
  orange = "#d26937",
  yellow = "#edb443",
  green = "#26a98b",
  aqua = "#33859e",
  blue = "#3b8eab",
  purple = "#888ca6",
}

local ok, generated = pcall(dofile, (vim.env.XDG_CACHE_HOME or (vim.env.HOME .. "/.cache")) .. "/matugen/nvim.lua")
if ok and type(generated) == "table" then
  palette = vim.tbl_extend("force", palette, generated)
end

local function rgb(hex)
  return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
end

local function lerp(a, b, t)
  return math.floor(a + (b - a) * t + 0.5)
end

--- t = 0 → a, t = 1 → b
local function mix(a, b, t)
  local ar, ag, ab = rgb(a)
  local br, bg, bb = rgb(b)
  return ("#%02x%02x%02x"):format(lerp(ar, br, t), lerp(ag, bg, t), lerp(ab, bb, t))
end

function M.apply()
  local c = palette

  vim.o.background = "dark"

  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true

  local fg = c.on_surface
  local bg = vim.g.transparent and "NONE" or c.surface
  local float = vim.g.transparent and "NONE" or c.surface_container_low
  local sel = mix(c.surface, c.primary, 0.22)
  local warn = c.orange

  -- syntax roles
  local p = {
    kw = c.red,
    fn = c.blue,
    ty = c.yellow,
    str = c.green,
    num = c.purple,
    const = c.purple,
    builtin = c.orange,
    param = c.blue,
    prop = c.blue,
    special = c.orange,
    op = c.on_surface_variant,
    delim = mix(c.on_surface_variant, c.outline, 0.4),
  }

  local hl = {
    -- editor
    Normal = { fg = fg, bg = bg },
    NormalNC = { fg = fg, bg = bg },
    NormalFloat = { fg = fg, bg = float },
    FloatBorder = { fg = c.outline, bg = float },
    FloatTitle = { fg = c.primary, bg = float, bold = true },
    SignColumn = { bg = bg },
    FoldColumn = { fg = c.outline, bg = bg },
    ColorColumn = { bg = c.surface_container_low },
    CursorLine = { bg = c.surface_container },
    CursorColumn = { bg = c.surface_container },
    CursorLineNr = { fg = c.primary, bold = true },
    LineNr = { fg = c.outline_variant },
    LineNrAbove = { fg = c.outline_variant },
    LineNrBelow = { fg = c.outline_variant },
    Visual = { bg = sel },
    VisualNOS = { bg = sel },
    Search = { fg = c.on_tertiary_container, bg = c.tertiary_container },
    CurSearch = { fg = c.on_tertiary, bg = c.tertiary },
    IncSearch = { fg = c.on_tertiary, bg = c.tertiary },
    Substitute = { fg = c.on_error, bg = c.error },
    MatchParen = { fg = c.tertiary, bold = true, underline = true },
    WinSeparator = { fg = c.outline_variant },
    Folded = { fg = c.on_surface_variant, bg = c.surface_container },
    NonText = { fg = c.outline_variant },
    Whitespace = { fg = c.outline_variant },
    SpecialKey = { fg = c.outline_variant },
    EndOfBuffer = { fg = bg },
    Conceal = { fg = c.outline },
    Directory = { fg = c.primary },
    Title = { fg = c.primary, bold = true },
    QuickFixLine = { bg = sel, bold = true },
    WildMenu = { fg = c.on_primary_container, bg = c.primary_container },
    Underlined = { underline = true },

    -- messages
    ErrorMsg = { fg = c.error, bold = true },
    WarningMsg = { fg = warn },
    MoreMsg = { fg = c.secondary },
    ModeMsg = { fg = c.on_surface_variant },
    Question = { fg = c.secondary },

    -- popup menu
    Pmenu = { fg = fg, bg = c.surface_container },
    PmenuSel = { fg = c.on_primary_container, bg = c.primary_container, bold = true },
    PmenuKind = { fg = c.secondary, bg = c.surface_container },
    PmenuExtra = { fg = c.outline, bg = c.surface_container },
    PmenuSbar = { bg = c.surface_container_high },
    PmenuThumb = { bg = c.outline },

    -- statusline / tabline
    StatusLine = { fg = c.on_surface_variant, bg = c.surface_container },
    StatusLineNC = { fg = c.outline, bg = c.surface_container },
    TabLine = { fg = c.outline, bg = c.surface_container },
    TabLineSel = { fg = c.on_primary_container, bg = c.primary_container, bold = true },
    TabLineFill = { bg = c.surface_container_low },

    -- diff
    DiffAdd = { bg = mix(c.surface, c.green, 0.18) },
    DiffChange = { bg = mix(c.surface, c.primary, 0.12) },
    DiffDelete = { fg = c.error, bg = mix(c.surface, c.error, 0.18) },
    DiffText = { bg = mix(c.surface, c.primary, 0.3) },
    Added = { fg = c.green },
    Changed = { fg = c.primary },
    Removed = { fg = c.error },

    -- syntax
    Comment = { fg = c.outline, italic = true },
    Constant = { fg = p.const },
    String = { fg = p.str },
    Character = { fg = p.str },
    Number = { fg = p.num },
    Boolean = { fg = p.const, bold = true },
    Float = { fg = p.num },
    Identifier = { fg = fg },
    Function = { fg = p.fn },
    Statement = { fg = p.kw },
    Operator = { fg = p.op },
    PreProc = { fg = p.special },
    Type = { fg = p.ty },
    Special = { fg = p.special },
    Delimiter = { fg = p.delim },
    Tag = { fg = p.kw },
    Error = { fg = c.error },
    Todo = { fg = c.on_tertiary, bg = c.tertiary, bold = true },

    -- treesitter (everything not listed falls back to the groups above)
    ["@variable"] = { fg = fg },
    ["@variable.builtin"] = { fg = p.builtin },
    ["@variable.parameter"] = { fg = p.param },
    ["@variable.member"] = { fg = p.prop },
    ["@property"] = { fg = p.prop },
    ["@constant.builtin"] = { fg = p.builtin },
    ["@function.builtin"] = { fg = p.builtin },
    ["@constructor"] = { fg = p.ty },
    ["@module"] = { fg = mix(fg, c.aqua, 0.4) },
    ["@keyword.return"] = { fg = p.kw, italic = true },
    ["@punctuation.bracket"] = { fg = p.delim },
    ["@punctuation.delimiter"] = { fg = p.delim },
    ["@tag"] = { fg = p.kw },
    ["@tag.attribute"] = { fg = p.prop },
    ["@tag.delimiter"] = { fg = p.delim },
    ["@markup.heading"] = { fg = c.primary, bold = true },
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.link"] = { fg = c.blue },
    ["@markup.link.url"] = { fg = c.blue, underline = true },
    ["@markup.raw"] = { fg = c.aqua },
    ["@comment.todo"] = { fg = c.on_tertiary, bg = c.tertiary, bold = true },
    ["@comment.note"] = { fg = c.on_primary, bg = c.primary, bold = true },
    ["@comment.warning"] = { fg = c.on_error, bg = warn, bold = true },
    ["@comment.error"] = { fg = c.on_error, bg = c.error, bold = true },

    -- lsp
    LspReferenceText = { bg = c.surface_container_high },
    LspReferenceRead = { bg = c.surface_container_high },
    LspReferenceWrite = { bg = c.surface_container_high, underline = true },
    LspInlayHint = { fg = c.outline, italic = true },
    LspCodeLens = { fg = c.outline },
    LspSignatureActiveParameter = { fg = c.primary, bold = true, underline = true },

    -- gitsigns
    GitSignsAdd = { fg = c.green },
    GitSignsChange = { fg = c.primary },
    GitSignsDelete = { fg = c.error },

    -- which-key / pickers
    WhichKey = { fg = c.tertiary, bold = true },
    WhichKeyGroup = { fg = c.primary },
    WhichKeyDesc = { fg = fg },
    WhichKeySeparator = { fg = c.outline },

    -- bufferline (mini.tabline): flat, the current buffer is bold and accented
    MiniTablineCurrent = { fg = c.primary, bg = bg, bold = true, underline = true, sp = c.primary },
    MiniTablineVisible = { fg = fg, bg = bg },
    MiniTablineHidden = { fg = c.outline, bg = bg },
    MiniTablineModifiedCurrent = { fg = c.tertiary, bg = bg, bold = true, underline = true, sp = c.primary },
    MiniTablineModifiedVisible = { fg = c.tertiary, bg = bg },
    MiniTablineModifiedHidden = { fg = mix(c.tertiary, c.surface, 0.35), bg = bg },
    MiniTablineFill = { bg = bg },

    -- snacks
    SnacksDashboardHeader = { fg = c.primary },
    SnacksDashboardKey = { fg = c.tertiary },
    SnacksDashboardIcon = { fg = c.primary },
    SnacksDashboardDesc = { fg = fg },
    SnacksDashboardFooter = { fg = c.outline, italic = true },
    SnacksIndent = { fg = c.surface_container },
    SnacksIndentScope = { fg = c.outline },
    SnacksPickerMatch = { fg = c.primary, bold = true },
    SnacksPickerDir = { fg = c.outline },

    -- blink.cmp
    BlinkCmpMenu = { fg = fg, bg = c.surface_container },
    BlinkCmpMenuBorder = { fg = c.outline_variant, bg = c.surface_container },
    BlinkCmpMenuSelection = { fg = c.on_primary_container, bg = c.primary_container, bold = true },
    BlinkCmpLabelMatch = { fg = c.primary, bold = true },
    BlinkCmpLabelDeprecated = { fg = c.outline, strikethrough = true },
    BlinkCmpKind = { fg = c.secondary },
    BlinkCmpGhostText = { fg = c.outline },
    BlinkCmpDoc = { fg = fg, bg = float },
    BlinkCmpDocBorder = { fg = c.outline, bg = float },

    -- statusline (see core/statusline.lua)
    StlBody = { fg = c.on_surface_variant, bg = c.surface_container },
    StlDim = { fg = c.outline, bg = c.surface_container },
    StlBranch = { fg = c.tertiary, bg = c.surface_container },
    StlError = { fg = c.error, bg = c.surface_container },
    StlWarn = { fg = warn, bg = c.surface_container },
    StlInfo = { fg = c.blue, bg = c.surface_container },
    StlHint = { fg = c.secondary, bg = c.surface_container },
    StlModeNormal = { fg = c.on_primary, bg = c.primary, bold = true },
    StlModeInsert = { fg = c.on_tertiary, bg = c.tertiary, bold = true },
    StlModeVisual = { fg = c.on_secondary, bg = c.secondary, bold = true },
    StlModeReplace = { fg = c.on_error, bg = c.error, bold = true },
    StlModeCommand = { fg = c.on_primary_container, bg = c.primary_container, bold = true },
    StlModeTerminal = { fg = c.on_secondary_container, bg = c.secondary_container, bold = true },
  }

  for name, col in pairs({ Error = c.error, Warn = warn, Info = c.blue, Hint = c.secondary, Ok = c.green }) do
    hl["Diagnostic" .. name] = { fg = col }
    hl["DiagnosticVirtualText" .. name] = { fg = col, bg = mix(c.surface, col, 0.1) }
    hl["DiagnosticUnderline" .. name] = { underline = true, sp = col }
  end

  for name, spec in pairs(hl) do
    vim.api.nvim_set_hl(0, name, spec)
  end

  -- :terminal / snacks terminal use the same palette
  local ansi = {
    c.surface_container_high, c.red, c.green, c.yellow,
    c.blue, c.purple, c.aqua, c.on_surface_variant,
  }
  for i, col in ipairs(ansi) do
    vim.g["terminal_color_" .. (i - 1)] = col
    vim.g["terminal_color_" .. (i + 7)] = mix(col, c.on_surface, 0.25)
  end

  vim.g.colors_name = "matugen"
end

function M.setup()
  vim.cmd.colorscheme("matugen")
end

return M
