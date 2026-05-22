-- Remaps for Netrw (explorer)
local status, wk = pcall(require, "which-key")

local netrwCmd = function()
    if vim.bo.filetype == "netrw" then
      vim.cmd("close")
    else
      vim.cmd("Lexplore %:h")
    end
end
if status then
  wk.add({ "<leader>e", netrwCmd, mode = "n", icon = "󰪶", desc = "File Explorer"})
else
  local vmap = vim.keymap.set
  vmap("n", "<leader>e", netrwCmd, { desc = "Toggles Explorer" })
end

