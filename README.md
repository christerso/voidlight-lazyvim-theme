# Voidlight Theme for LazyVim

A minimal dark theme for LazyVim, ported from christerso's [voidlight Emacs theme](https://github.com/christerso/voidlight-emacs-theme).

![Voidlight Theme Preview](https://img.shields.io/badge/theme-voidlight-blue?style=for-the-badge)

## Philosophy

Voidlight embodies a distraction-free coding environment with:

- **Pure black backgrounds** (`#000000`) for deep focus
- **Subdued, warm tones** that reduce eye strain
- **Orange accent colors** (`#d98e1d`) for syntax highlighting
- **Minimal visual noise** with carefully chosen grays
- **High contrast** where it matters, soft everywhere else

## Installation

### Using LazyVim

```lua
-- In your lazyvim config
return {
  "christer/voidlight-lazyvim-theme",
  name = "voidlight",
  lazy = false, -- Load at startup
  priority = 1000, -- High priority
  config = function()
    require("voidlight").setup()
  end,
}
```

### Manual Installation

1. Clone this repository:
```bash
git clone https://github.com/christer/voidlight-lazyvim-theme.git ~/.config/nvim/lua/voidlight
```

2. Add to your LazyVim config:
```lua
-- In ~/.config/nvim/lua/config/lazy.lua
{ "christer/voidlight-lazyvim-theme", name = "voidlight" }
```

### Usage

Add to your LazyVim configuration:

```lua
-- In ~/.config/nvim/lua/config/options.lua
vim.cmd.colorscheme "voidlight"
```

Or use the LazyVim colorscheme command:

```vim
:colorscheme voidlight
```

## Color Palette

| Category | Color | Hex | Usage |
|----------|-------|-----|-------|
| **Background** | Background | `#000000` | Main background |
| | Current Line | `#1a1a1a` | Cursor line |
| | Selection | `#2b3a4c` | Visual selection |
| **Foreground** | Foreground | `#c5c8ce` | Main text |
| | Dimmed | `#9ca0a4` | Comments, UI |
| | Muted | `#70757a` | Line numbers |
| **Accents** | Primary | `#d98e1d` | Keywords, functions |
| | Warm | `#d7975a` | Variables, strings |
| | Blue | `#5d89c7` | Types, constants |
| | Purple | `#8b7fa8` | Special characters |
| **Diagnostics** | Error | `#b5645d` | Errors, deletions |
| | Warning | `#b48ead` | Warnings, attention |
| | Info | `#5d89c7` | Information |
| | Success | `#6b8b74` | Additions, success |

## Features

- **Complete Tree-sitter Support**: All major syntax highlighting
- **LSP Integration**: Semantic highlighting, diagnostics, references
- **UI Components**: Statusline, tabline, telescope, which-key
- **Git Integration**: Git signs, diff highlighting
- **Terminal Colors**: Coordinated terminal palette
- **LazyVim Specific**: Optimized for LazyVim's plugin ecosystem

### Supported Plugins

- Telescope.nvim
- nvim-cmp
- gitsigns.nvim
- which-key.nvim
- LazyVim's built-in UI components

## Screenshots

*Coming soon - submit a PR with your screenshots!*

## Customization

You can override colors in your LazyVim config:

```lua
-- Override specific colors
vim.g.voidlight_colors = {
  accent = "#ff8800", -- Change accent to brighter orange
  bg = "#0a0a0a",     -- Slightly less harsh black
}

-- Apply overrides
require("voidlight").setup({
  colors = vim.g.voidlight_colors,
})
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with various file types
5. Submit a pull request

### Development

To test changes locally:

```bash
# Clone your fork
git clone https://github.com/yourusername/voidlight-lazyvim-theme.git

# In Neovim, set the runtime path
:set runtimepath+=/path/to/voidlight-lazyvim-theme

# Reload the colorscheme
:colorscheme voidlight
```

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Original [voidlight Emacs theme](https://github.com/christerso/voidlight-emacs-theme) by christerso
- [LazyVim](https://github.com/LazyVim/LazyVim) for the excellent Neovim distribution
- The Neovim community for inspiration and feedback

---

**Enjoy coding in the void! 🚀**