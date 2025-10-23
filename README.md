# Voidlight Theme for Neovim

A minimalist dark theme for Neovim.

## Description

Voidlight is a dark theme that uses pure black backgrounds with warm orange accents for a distraction-free coding experience.

## Preview

![Voidlight Theme Preview](2025-10-23-175300_hyprshot.png)

- **Background**: Pure black (`#000000`) with subtle variations
- **Primary Accent**: Warm orange (`#d98e1d`) for syntax highlighting
- **Support**: Full Tree-sitter, LSP, and popular plugin integration

## Installation

### LazyVim

```lua
-- In ~/.config/nvim/lua/plugins/voidlight.lua
return {
  "christerso/voidlight-lazyvim-theme",
  name = "voidlight",
  lazy = false,
  priority = 1000,
  config = function()
    require("voidlight").setup()
    vim.cmd.colorscheme "voidlight"
  end,
}
```

### Manual

```bash
git clone https://github.com/christerso/voidlight-lazyvim-theme.git ~/.config/nvim/lua/voidlight
```

Then add to your LazyVim config:

```lua
return {
  "christerso/voidlight-lazyvim-theme",
  name = "voidlight"
}
```

And set the colorscheme:

```lua
vim.cmd.colorscheme "voidlight"
```

## Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| Background | `#000000` | Main background |
| Current Line | `#1a1a1a` | Cursor line |
| Selection | `#2b3a4c` | Visual selection |
| Foreground | `#c5c8ce` | Main text |
| Accent | `#d98e1d` | Keywords |
| Functions | `#6b99d2` | Function names |
| Error | `#b5645d` | Error highlighting |
| Success | `#6b8b74` | Additions, success |

## Features

- Tree-sitter syntax highlighting
- LSP semantic highlighting
- Git signs integration
- Telescope, nvim-cmp, which-key support
- Terminal colors

## Customization

```lua
require("voidlight").setup({
  colors = {
    accent = "#ff6b35",  -- Change accent color
    bg = "#0a0a0a",      -- Change background
  }
})
```

## License

MIT License - see [LICENSE](LICENSE) file.