-- vim: set ft=lua :
-- LazyVim theme based on christerso's voidlight Emacs theme
-- Minimal dark theme with subdued tones, warm highlights, and distraction-free aesthetic

local M = {}

-- Set the colorscheme name
vim.g.colors_name = "voidlight"

M.name = "voidlight"
M.style = "dark"

-- Color palette
M.colors = {
  -- Core colors from voidlight Emacs theme
  bg = "#000000",          -- Pure black background
  bg2 = "#1a1a1a",         -- Current line background
  bg3 = "#222222",         -- Block/background highlight
  sel = "#2b3a4c",         -- Selection
  fg = "#c5c8ce",          -- Foreground
  fg2 = "#9ca0a4",         -- Dimmed foreground
  fg3 = "#70757a",         -- Comment/secondary foreground
  comment = "#5e6a82",      -- Comments
  accent = "#d98e1d",       -- Orange accent (primary)
  warm = "#d7975a",         -- Warm amber
  blue = "#5d89c7",         -- Calm blue
  func = "#6b99d2",         -- Function blue
  error = "#b5645d",       -- Error red
  warning = "#b48ead",      -- Warning magenta

  -- Extended color palette for LazyVim
  cyan = "#5d9d8d",
  green = "#6b8b74",
  purple = "#8b7fa8",
  orange_alt = "#d9a56d",
  red_alt = "#c5656d",

  -- UI elements
  border = "#333333",
  highlight = "#2a2a2a",
  none = "NONE",

  -- LazyVim specific colors
  git_add = "#6b8b74",
  git_change = "#6b99d2",
  git_delete = "#b5645d",
  git_dirty = "#d98e1d",

  -- Diagnostics
  info = "#5d89c7",
  hint = "#6b99d2",
  warn = "#b48ead",
  error_bg = "#3a2a2a",

  -- Search
  search_fg = "#c5c8ce",
  search_bg = "#2b3a4c",

  -- Visual elements
  visual = "#333366",
  indent = "#1a1a1a",
  indent_guide = "#0a0a0a",

  -- Syntax highlighting
  keyword = "#d98e1d",      -- Orange for keywords
  variable = "#d7975a",    -- Warm amber for variables
  constant = "#5d89c7",    -- Blue for constants
  function_name = "#6b99d2", -- Function blue
  type = "#6b8b74",        -- Green hint for types
  string = "#9ca0a4",      -- Gray for strings
  number = "#b48ead",      -- Magenta for numbers
  boolean = "#d98e1d",     -- Orange for booleans
  operator = "#c5c8ce",    -- Light gray for operators
  punctuation = "#70757a", -- Darker gray for punctuation
  special = "#b48ead",     -- Magenta for special

  -- Tree-sitter (LazyVim specific)
  property = "#d7975a",
  method = "#6b99d2",
  constructor = "#d98e1d",
  parameter = "#c5c8ce",

  -- LSP
  lsp_reference = "#5d89c7",
  lsp_definition = "#6b99d2",
  lsp_type = "#6b8b74",
  lsp_typedef = "#5d89c7",

  -- Markdown
  markdown_code = "#1a1a1a",
  markdown_h1 = "#d98e1d",
  markdown_h2 = "#6b99d2",

  -- Other UI
  tabline_fg = "#70757a",
  tabline_bg = "#1a1a1a",
  tabline_sel = "#2b3a4c",

  statusline_fg = "#c5c8ce",
  statusline_bg = "#1a1a1a",
  statusline_nc = "#222222",

  -- Fold
  fold = "#2a2a2a",
  fold_active = "#333333",
}

-- Terminal colors
M.terminal_colors = {
  red = "#b5645d",
  green = "#6b8b74",
  yellow = "#d98e1d",
  blue = "#5d89c7",
  magenta = "#b48ead",
  cyan = "#5d9d8d",
  white = "#c5c8ce",
  black = "#000000",
}

-- Highlight groups
M.highlights = {
  -- Basic
  Normal = { fg = M.colors.fg, bg = M.colors.bg },
  NormalNC = { fg = M.colors.fg2, bg = M.colors.bg },
  NormalFloat = { fg = M.colors.fg, bg = M.colors.bg2 },
  FloatBorder = { fg = M.colors.border },

  -- Selection
  Visual = { bg = M.colors.visual },
  VisualNC = { bg = M.colors.visual },
  VisualBold = { bg = M.colors.visual, bold = true },

  -- Cursor
  Cursor = { fg = M.colors.bg, bg = M.colors.accent },
  CursorIM = { fg = M.colors.bg, bg = M.colors.accent },
  CursorLine = { bg = M.colors.bg2 },
  CursorLineNC = { bg = M.colors.bg3 },

  -- Search
  IncSearch = { fg = M.colors.search_fg, bg = M.colors.search_bg },
  Search = { fg = M.colors.search_fg, bg = M.colors.search_bg },

  -- Messages
  ErrorMsg = { fg = M.colors.error },
  WarningMsg = { fg = M.colors.warning },
  InfoMsg = { fg = M.colors.info },
  ModeMsg = { fg = M.colors.fg2 },
  MoreMsg = { fg = M.colors.blue },

  -- UI Elements
  StatusLine = { fg = M.colors.statusline_fg, bg = M.colors.statusline_bg },
  StatusLineNC = { fg = M.colors.statusline_fg, bg = M.colors.statusline_nc },
  WinBar = { fg = M.colors.fg2, bg = M.colors.bg3 },
  WinBarNC = { fg = M.colors.fg3, bg = M.colors.bg3 },
  WinSeparator = { fg = M.colors.border },

  -- Line numbers
  LineNr = { fg = M.colors.fg3 },
  LineNrAbove = { fg = M.colors.fg3 },
  LineNrBelow = { fg = M.colors.fg3 },
  CursorLineNr = { fg = M.colors.accent },

  -- Fold
  Folded = { fg = M.colors.fg3 },
  FoldColumn = { bg = M.colors.bg },
  SignColumn = { bg = M.colors.bg },

  -- Tabs
  TabLine = { fg = M.colors.tabline_fg, bg = M.colors.tabline_bg },
  TabLineSel = { fg = M.colors.tabline_fg, bg = M.colors.tabline_sel },
  TabLineFill = { bg = M.colors.bg },

  -- Pmenu
  Pmenu = { fg = M.colors.fg, bg = M.colors.bg2 },
  PmenuSel = { fg = M.colors.bg, bg = M.colors.accent },
  PmenuSbar = { bg = M.colors.bg3 },
  PmenuThumb = { bg = M.colors.fg3 },

  -- Diagnostics
  DiagnosticError = { fg = M.colors.error },
  DiagnosticWarn = { fg = M.colors.warning },
  DiagnosticInfo = { fg = M.colors.info },
  DiagnosticHint = { fg = M.colors.hint },
  DiagnosticVirtualText = { fg = M.colors.fg3 },
  DiagnosticUnderlineError = { undercurl = true, sp = M.colors.error },
  DiagnosticUnderlineWarn = { undercurl = true, sp = M.colors.warning },
  DiagnosticUnderlineInfo = { undercurl = true, sp = M.colors.info },
  DiagnosticUnderlineHint = { undercurl = true, sp = M.colors.hint },

  -- Git
  GitSignsAdd = { fg = M.colors.git_add },
  GitSignsChange = { fg = M.colors.git_change },
  GitSignsDelete = { fg = M.colors.git_delete },
  GitSignsUntracked = { fg = M.colors.fg3 },

  -- Tree-sitter
  ["@variable"] = { fg = M.colors.variable },
  ["@variable.builtin"] = { fg = M.colors.warm },
  ["@constant"] = { fg = M.colors.constant },
  ["@constant.builtin"] = { fg = M.colors.accent },
  ["@string"] = { fg = M.colors.string },
  ["@string.documentation"] = { fg = M.colors.fg2 },
  ["@string.regexp"] = { fg = M.colors.purple },
  ["@character"] = { fg = M.colors.accent },
  ["@character.special"] = { fg = M.colors.warning },
  ["@number"] = { fg = M.colors.number },
  ["@boolean"] = { fg = M.colors.boolean },
  ["@float"] = { fg = M.colors.number },
  ["@annotation"] = { fg = M.colors.fg3 },
  ["@attribute"] = { fg = M.colors.warm },
  ["@keyword"] = { fg = M.colors.keyword },
  ["@keyword.function"] = { fg = M.colors.keyword },
  ["@keyword.operator"] = { fg = M.colors.operator },
  ["@keyword.return"] = { fg = M.colors.accent },
  ["@conditional"] = { fg = M.colors.keyword },
  ["@repeat"] = { fg = M.colors.keyword },
  ["@label"] = { fg = M.colors.warning },
  ["@operator"] = { fg = M.colors.operator },
  ["@function"] = { fg = M.colors.function_name },
  ["@function.builtin"] = { fg = M.colors.accent },
  ["@function.macro"] = { fg = M.colors.accent },
  ["@function.method"] = { fg = M.colors.func },
  ["@constructor"] = { fg = M.colors.constructor },
  ["@type"] = { fg = M.colors.type },
  ["@type.builtin"] = { fg = M.colors.blue },
  ["@type.definition"] = { fg = M.colors.type },
  ["@property"] = { fg = M.colors.property },
  ["@parameter"] = { fg = M.colors.parameter },
  ["@punctuation"] = { fg = M.colors.punctuation },
  ["@punctuation.delimiter"] = { fg = M.colors.punctuation },
  ["@punctuation.bracket"] = { fg = M.colors.punctuation },
  ["@tag"] = { fg = M.colors.accent },
  ["@tag.attribute"] = { fg = M.colors.warm },
  ["@tag.delimiter"] = { fg = M.colors.fg2 },
  ["@markup"] = { fg = M.colors.fg },
  ["@markup.heading"] = { fg = M.colors.accent, bold = true },
  ["@markup.raw"] = { fg = M.colors.blue },
  ["@markup.raw.markdown"] = { fg = M.colors.blue },
  ["@markup.link"] = { fg = M.colors.blue, underline = true },
  ["@markup.link.url"] = { fg = M.colors.blue, underline = true },
  ["@markup.list"] = { fg = M.colors.fg },
  ["@markup.list.checked"] = { fg = M.colors.accent },
  ["@markup.list.unchecked"] = { fg = M.colors.fg3 },
  ["@diff.plus"] = { fg = M.colors.git_add },
  ["@diff.minus"] = { fg = M.colors.git_delete },
  ["@diff.delta"] = { fg = M.colors.git_change },
}

-- LazyVim specific integrations
M.integrations = {
  telescope = {
    -- Use theme colors for telescope
    results_title = { fg = M.colors.accent },
    selection_caret = { fg = M.colors.accent },
    multi_icon = { fg = M.colors.warning },
    prompt_prefix = { fg = M.colors.blue },
    prompt_border = { fg = M.colors.border },
  },

  whichkey = {
    -- Use theme colors for which-key
    icons = { fg = M.colors.accent },
    group_name = { fg = M.colors.blue },
    desc = { fg = M.colors.fg2 },
    border = { fg = M.colors.border },
  },

  cmp = {
    -- Completion menu colors
    fg = M.colors.fg,
    bg = M.colors.bg2,
    border = M.colors.border,
    selected_fg = M.colors.bg,
    selected_bg = M.colors.accent,
    item_abbr = { fg = M.colors.fg3 },
    item_kind = { fg = M.colors.accent },
    item_menu = { fg = M.colors.warm },
  },

  gitsigns = {
    add = { fg = M.colors.git_add },
    change = { fg = M.colors.git_change },
    delete = { fg = M.colors.git_delete },
    untracked = { fg = M.colors.fg3 },
  },
}

-- Load the highlights immediately when the colorscheme is loaded
for group, highlight in pairs(M.highlights) do
  vim.api.nvim_set_hl(0, group, highlight)
end

-- Set terminal colors
for name, color in pairs(M.terminal_colors) do
  vim.g["terminal_color_" .. name:upper()] = color
end

return M