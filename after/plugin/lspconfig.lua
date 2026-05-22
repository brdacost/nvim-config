local status, wk = pcall(require, "which-key")

if status then
  wk.add({ "<leader>M", vim.cmd.Mason, desc = "Mason", icon = "󱁤" })
else
  vim.keymap.set("n", "<leader>M", vim.cmd.Mason)
end

require("mason").setup {
  ui = {
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗"
    }
  }
}

require("mason-lspconfig").setup {
  ensure_installed = {
    "lua_ls",
    "ts_ls",
    "pyright",
    "html",
    "cssls",
    "eslint",
    "bashls",
    "jsonls",
    "sqlls",
  },
  automatic_installation = true,
}
