local status, wk = pcall(require, "which-key")

if status then
  wk.add({ "<leader>w", vim.cmd.w, desc = "Save file", icon = "", mode = "n" })
  wk.add({ "<leader>q", vim.cmd.q, desc = "Quit all", icon = "󰩈", mode = "n" })
  wk.add({ "<leader>Q", "<cmd>quitall!<cr>", desc = "Quit all (no save)", icon = "󰩈", mode = "n" })
  wk.add({ "<leader>H", vim.cmd.noh, desc = "Deactivates search highlight", icon = "󱜟", mode = "n" })

  wk.add({ "<leader>p", [["_dP]], desc = "Paste without yanking", icon = "󰆒", mode = "x" })
  wk.add({ "<leader>y", '"+y',  desc = "Yank to clipboard", icon = "",mode = { "n", "x" } })
  wk.add({ "<leader>Y", '"+Y',  desc = "Yank line to clipboard", icon = "", mode = "n" })
  wk.add({ "<leader>d", '"_d', desc = "Delete without yank", icon = "󰠙", mode = { "n", "x" } })

else
  local vmap = vim.keymap.set

  vmap("n", "<leader>w", vim.cmd.w, { desc = "Save file" })
  vmap("n", "<leader>q", vim.cmd.q, { desc = "Quit all" })
  vmap("n", "<leader>Q", "<cmd>quitall!<cr>", { desc = "Quit all (no save)" })
  vmap("n", "<leader>H", vim.cmd.noh, { desc = "Deactivates search highlight" })

  -- Better paste (don't override register)
  vmap("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })

  -- Clipboard operations
  vmap({ "n", "x" }, "<leader>y", '"+y', { desc = "Yank to clipboard" })
  vmap("n", "<leader>Y", '"+Y', { desc = "Yank line to clipboard" })

  -- Delete without yanking
  vmap({ "n", "x" }, "<leader>d", '"_d', { desc = "Delete without yank" })

end
