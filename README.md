# 🚀 Neovim Config (0.12+)

A modern, minimal Neovim configuration with native LSP, AI integration, and no telemetry.

## ✨ Features

- **Native LSP** (Neovim 0.12+ `vim.lsp.config`)
- **Autocompletion** with blink.cmp
- **Fuzzy finding** with Telescope + fzf
- **Syntax highlighting** with Treesitter
- **Git integration** with Fugitive + Gitsigns
- **AI coding** with CodeCompanion (Claude, Ollama, OpenAI)
- **File navigation** with Harpoon 2
- **Beautiful UI** with Catppuccin + Lualine

## 📋 Requirements

- Neovim >= 0.12.0
- Git
- Node.js (for LSP servers)
- Python 3 (for Python LSP)
- ripgrep (`rg`) for Telescope live grep
- fd for Telescope find files
- A Nerd Font (for icons)

## 🔧 Installation

### Quick Install (Linux/macOS/WSL)

```bash
# Backup existing config
mv ~/.config/nvim ~/.config/nvim.bak

# Clone this repo
git clone https://github.com/YOUR_USERNAME/nvim-config.git ~/.config/nvim

# Start Neovim (plugins will auto-install)
nvim
```

