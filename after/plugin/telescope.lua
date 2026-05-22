-- Telescope (fuzzy finder) remaps
local builtin = require('telescope.builtin')

local status, wk = pcall(require, "which-key")
if status then
  wk.add({ '<leader>f', "<cmd>noop<cr>", group = 'Telescope', icon = "󰱼" })

  -- Files
  wk.add({ '<leader>ff', builtin.find_files, desc = 'Find files' })
  wk.add({ '<leader>ft', builtin.live_grep, desc = 'Live grep' })
  wk.add({ '<leader>fb', builtin.buffers, desc = 'Buffers' })
  wk.add({ '<leader>fr', builtin.oldfiles, desc = 'Recent files' })

  -- Git
  wk.add({ '<leader>fgf', builtin.git_files, desc = 'Find git file' })
  wk.add({ '<leader>fgc', builtin.git_commits, desc = 'Find git commit' })
  wk.add({ '<leader>fgs', builtin.git_status, desc = 'Find git status' })

  -- LSP
  wk.add({ '<leader>fls', builtin.lsp_document_symbols, desc = 'Find Document Symbol' })
  wk.add({ '<leader>flS', builtin.lsp_workspace_symbols, desc = 'Find Workspace Symbol' })

  -- Diagnostics
  wk.add({ '<leader>fxw', builtin.diagnostics, desc = 'Find Workspace Diagnostics' })

  -- Resume Last search
  wk.add({ '<leader><leader>', builtin.resume, desc = 'Resume last search' })

  -- Search
  wk.add({ '<leader>fk', builtin.keymaps, desc = 'Keymaps' })
  wk.add({ '<leader>fc', builtin.commands, desc = 'Commands' })
  wk.add({ '<leader>fh', builtin.help_tags, desc = 'Help tags' })
  wk.add({
    '<leader>fs',
    function()
      builtin.grep_string({ search = vim.fn.input("Grep > ") })
    end,
    desc = 'Project Grep search'
  })
else
  vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
  vim.keymap.set('n', '<leader>fg', builtin.git_files, { desc = 'Telescope find git' })
  vim.keymap.set('n', '<leader>ft', builtin.live_grep, { desc = 'Telescope live grep' })
  vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
  vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
  vim.keymap.set('n', '<leader>fs', function()
    builtin.grep_string({ search = vim.fn.input("Grep > ") })
  end)
end
