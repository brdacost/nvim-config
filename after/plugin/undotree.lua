-- Remaps for Undotree
local status, wk = pcall(require, "which-key")

if status then
  wk.add({ "<leader>U", vim.cmd.UndotreeToggle, desc = "Toggle Undotree", icon = "" })
else
  local vmap = vim.keymap.set
  vmap("n", "<leader>U", vim.cmd.UndotreeToggle, { desc = "Toggle Undotree" })
end
