-- Voidlight theme for LazyVim
-- Ported from christerso's voidlight Emacs theme

local M = {}

-- Load the theme colors
local colors = require("voidlight.colors")

M.name = "voidlight"
M.colors = colors.colors
M.highlights = colors.highlights
M.integrations = colors.integrations
M.terminal_colors = colors.terminal_colors

-- Setup function for LazyVim
function M.setup(opts)
  opts = opts or {}

  -- Override colors if provided
  if opts.colors then
    M.colors = vim.tbl_deep_extend("force", M.colors, opts.colors)
  end

  -- Load the colorscheme
  vim.cmd("colorscheme voidlight")
end

-- Load function for Neovim
function M.load()
  -- Set colors
  for group, highlight in pairs(M.highlights) do
    vim.api.nvim_set_hl(0, group, highlight)
  end

  -- Set terminal colors
  for name, color in pairs(M.terminal_colors) do
    vim.g["terminal_color_" .. name:upper()] = color
  end

  -- Apply LazyVim integrations if available
  if vim.g.lazyvim then
    M.apply_lazyvim_integrations()
  end
end

-- Apply LazyVim-specific integrations
function M.apply_lazyvim_integrations()
  -- Telescope integration
  if pcall(require, "telescope") then
    for group, highlight in pairs(M.integrations.telescope or {}) do
      vim.api.nvim_set_hl(0, group, highlight)
    end
  end

  -- Which-key integration
  if pcall(require, "which-key") then
    for group, highlight in pairs(M.integrations.whichkey or {}) do
      vim.api.nvim_set_hl(0, group, highlight)
    end
  end

  -- CMP integration
  if pcall(require, "cmp") then
    for group, highlight in pairs(M.integrations.cmp or {}) do
      vim.api.nvim_set_hl(0, group, highlight)
    end
  end

  -- Git signs integration
  if pcall(require, "gitsigns") then
    for group, highlight in pairs(M.integrations.gitsigns or {}) do
      vim.api.nvim_set_hl(0, group, highlight)
    end
  end
end

-- Auto-load when called as colorscheme
vim.api.nvim_create_user_command("Voidlight", function()
  M.load()
end, {})

-- Register the colorscheme
vim.api.nvim_create_autocmd("ColorSchemePre", {
  pattern = "voidlight",
  callback = function()
    M.load()
  end,
})

return M