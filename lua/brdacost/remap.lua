-- Global Variable and Options configs, Remappings and Autocommands

-- NOTE: more remaps or configs can exist in after/plugin/which-key.lua
-- or in the plugin-specific file

-- Modifying Global variables
local vglobal = vim.g

vglobal.netrw_banner = 0
vglobal.netrw_winsize = 20
vglobal.netrw_liststyle = 0
-- Neovim Configs for proper clipboard management
vglobal.clipboard = {
  name = 'WslClipboard',
  copy = {
    ['+'] = 'clip.exe',
    ['*'] = 'clip.exe',
  },
  paste = {
    ['+'] = 'powershell.exe -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
    ['*'] = 'powershell.exe -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
  },
  cache_enabled = 0,
}

-- General (N)VIM configs (vim options)
local vopts = vim.o

vopts.number = true
vopts.relativenumber = true
vopts.signcolumn = "yes"
vopts.scrolloff = 8
vopts.sidescrolloff = 8
vopts.tabstop = 2
vopts.shiftwidth = 2
vopts.smartindent = true
vopts.autoindent = true
vopts.expandtab = true
vopts.wrap = false
vopts.smartcase = true
vopts.ignorecase = true
vopts.incsearch = true
vopts.mouse = "nvi"
vopts.termguicolors = true
vopts.swapfile = false
vopts.timeoutlen = 300
-- commented to avoid conflict with blink.cmp
-- vopts.completeopt = "menu,menuone,noinsert"

-- General remappings
local vmap = vim.keymap.set

-- Better navigation
-- NOTE: this two commented remaps break which-key scrolling
-- vmap("n", "<C-d>", "<C-d>zz", { desc = "Scroll down centered" })
-- vmap("n", "<C-u>", "<C-u>zz", { desc = "Scroll up centered" })
vmap("n", "n", "nzzzv", { desc = "Next search centered" })
vmap("n", "N", "Nzzzv", { desc = "Prev search centered" })

-- Window navigation
vmap("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vmap("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
vmap("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
vmap("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Resize windows
vmap("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
vmap("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
vmap("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
vmap("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })

-- Buffer navigation
vmap("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev buffer" })
vmap("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
vmap("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete buffer" })

-- Move lines
vmap("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
vmap("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

-- Diagnostic navigation
vmap("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous diagnostic" })
vmap("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next diagnostic" })
vmap("n", "<leader>xd", vim.diagnostic.open_float, { desc = "Show diagnostic" })
vmap("n", "<leader>xl", vim.diagnostic.setloclist, { desc = "Diagnostic loclist" })

-- Remaps for Netrw (explorer)
vmap("n", "<leader>e", function()
  if vim.bo.filetype == "netrw" then
    vim.cmd("close")
  else
    vim.cmd("Lexplore %:h")
  end
end, { desc = "Toggles Explorer" })

-- Autocomands and Augroups
local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Netrw mappings
autocmd("FileType", {
  group = augroup("netrw_mappings", { clear = true }),
  pattern = "netrw",
  callback = function()
    local opts = { buffer = true, remap = true }
    vim.keymap.set("n", "H", "u", opts)    -- Go back in history
    vim.keymap.set("n", "h", "-^", opts)   -- Go up a directory
    vim.keymap.set("n", "l", "<cr>", opts) -- Open file/directory
    -- Windows navigation (was not working outside the callback)
    vim.keymap.set("n", "<C-h>", "<C-w>h", opts)
    vim.keymap.set("n", "<C-j>", "<C-w>j", opts)
    vim.keymap.set("n", "<C-k>", "<C-w>k", opts)
    vim.keymap.set("n", "<C-l>", "<C-w>l", opts)
  end,
})

-- Quick close for help windows
autocmd("FileType", {
  group = augroup("user_cmds", { clear = true }),
  pattern = { "help", "man", "checkhealth" },
  callback = function()
    vmap("n", "q", "<cmd>close<cr>", { buffer = true, desc = "Close window" })
  end,
  desc = "Quick close with q",
})

-- Highlight on yank
autocmd("TextYankPost", {
  group = augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
  end,
})

-- Remove trailing whitespace on save
autocmd("BufWritePre", {
  group = augroup("trim_whitespace", { clear = true }),
  pattern = "*",
  command = [[%s/\s\+$//e]],
})

-- Auto-resize splits on window resize
autocmd("VimResized", {
  group = augroup("resize_splits", { clear = true }),
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})

-- Return to last edit position
autocmd("BufReadPost", {
  group = augroup("last_position", { clear = true }),
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})
