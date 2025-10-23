<div align="center">

# 🌌 Voidlight Theme for Neovim

**A minimalist dark theme that transforms your coding experience into pure, focused bliss.**

[![GitHub stars](https://img.shields.io/github/stars/christer/voidlight-lazyvim-theme?style=social)](https://github.com/christer/voidlight-lazyvim-theme/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/christer/voidlight-lazyvim-theme?style=social)](https://github.com/christer/voidlight-lazyvim-theme/network/members)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Lua](https://img.shields.io/badge/Made%20with-Lua-blue.svg)](https://www.lua.org/)

</div>

---

## ✨ What is Voidlight?

Voidlight isn't just another dark theme—it's a philosophy. Born from the depths of space and forged in the fires of minimalism, Voidlight strips away the visual noise and leaves you with what matters most: **your code**.

Inspired by the [original Voidlight Emacs theme](https://github.com/christerso/voidlight-emacs-theme), this Neovim theme brings the same soul-soothing aesthetic to your daily coding ritual.

## 🎨 The Philosophy

**"In the void of pure black, code becomes art."**

Voidlight embraces these principles:

- **🖤 Pure Black Backgrounds** (`#000000`) - Enter the zone with absolute darkness
- **🔥 Warm Orange Accents** (`#d98e1d`) - Gentle warmth that guides your eyes
- **🌊 Subdued Gradients** - Soft transitions that reduce eye strain
- **⚡ High Contrast, Low Noise** - See what matters, ignore what doesn't
- **🧘 Distraction-Free Coding** - Find your flow state and stay there

## 🚀 Quick Start

### LazyVim Users (Recommended)

```lua
-- In ~/.config/nvim/lua/plugins/voidlight.lua
return {
  "christer/voidlight-lazyvim-theme",
  name = "voidlight",
  lazy = false, -- Load at startup
  priority = 1000, -- High priority
  config = function()
    require("voidlight").setup()
    vim.cmd.colorscheme "voidlight"
  end,
}
```

### Manual Installation

```bash
# Clone to your Neovim config
git clone https://github.com/christer/voidlight-lazyvim-theme.git ~/.config/nvim/lua/voidlight

# Add to your LazyVim config
echo 'return { "christer/voidlight-lazyvim-theme", name = "voidlight" }' > ~/.config/nvim/lua/plugins/voidlight.lua
```

## 🎯 Color Palette

### The Soul of Voidlight

| Element | Color | Hex | Purpose |
|---------|-------|-----|---------|
| **🌑 The Void** | Background | `#000000` | Pure infinite black |
| **🌅 Dawn** | Current Line | `#1a1a1a` | First light of focus |
| **🌊 Twilight** | Selection | `#2b3a4c` | Oceanic calm for selections |
| **✨ Starlight** | Foreground | `#c5c8ce` | Distant stars of code |
| **🌫️ Nebula** | Dimmed Text | `#9ca0a4` | Cosmic dust for comments |
| **🔥 Solar Flare** | Primary Accent | `#d98e1d` | Warm solar energy |
| **💎 Aurora** | Functions | `#6b99d2` | Northern lights for logic |
| **🌿 Moss** | Success | `#6b8b74` | Earth tones for additions |
| **🩸 Crimson** | Errors | `#b5645d` | Mars red for warnings |

## 🛸 Advanced Features

### ✅ Complete Neovim Integration

- **🌳 Tree-sitter Support** - Syntax highlighting that understands your code
- **🔌 LSP Integration** - Semantic intelligence, diagnostics, and references
- **🔭 Telescope Integration** - Search the cosmos with style
- **⌨️ Which-Key Integration** - Navigate your keybindings elegantly
- **📊 Git Integration** - See your changes with git signs
- **🎨 UI Harmony** - Statusline, tabline, and everything in between

### 🎮 Supported Plugins

| Plugin | Integration Level |
|--------|------------------|
| 🔭 Telescope.nvim | ✅ Full |
| 🔌 nvim-cmp | ✅ Full |
| 📊 gitsigns.nvim | ✅ Full |
| ⌨️ which-key.nvim | ✅ Full |
| 🌳 Tree-sitter | ✅ Complete |
| 🔌 LSP | ✅ Full |

## 🎨 Customization

Voidlight is your canvas. Make it yours:

```lua
-- Override the cosmic colors
require("voidlight").setup({
  colors = {
    accent = "#ff6b35",  -- Brighter solar flare
    bg = "#0a0a0a",      -- Softer void
    warm = "#e8a87c",    -- Warmer sunrise
  }
})

-- Or just tweak specific colors
vim.g.voidlight_colors = {
  accent = "#ff6b35",
  bg = "#0a0a0a",
}
```

## 📸 Gallery

*Add your own screenshots! Submit a PR to showcase your Voidlight setup.*

## 🛠️ Development

Want to contribute to the void?

```bash
# Clone the cosmos
git clone https://github.com/christer/voidlight-lazyvim-theme.git
cd voidlight-lazyvim-theme

# Test locally
nvim --cmd "set runtimepath+=." -c "colorscheme voidlight"

# Make your magic
# ...

# Share with the universe
git push origin main
```

## 🙏 Acknowledgments

- **Original Creator**: [christerso](https://github.com/christerso) for the [Voidlight Emacs theme](https://github.com/christerso/voidlight-emacs-theme)
- **LazyVim**: For creating the ultimate Neovim distribution
- **The Neovim Community**: For pushing the boundaries of what's possible

## 📜 License

This theme is released under the [MIT License](LICENSE) - use it, modify it, love it.

---

<div align="center">

**🌌 Dive into the void. Let your code shine. 🚀**

[⭐ Star this repo](https://github.com/christer/voidlight-lazyvim-theme) | [🐛 Report Issues](https://github.com/christer/voidlight-lazyvim-theme/issues) | [💡 Feature Requests](https://github.com/christer/voidlight-lazyvim-theme/issues/new)

Made with 💜 in the void

</div>