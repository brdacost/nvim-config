local status, wk = pcall(require, "which-key")

if status then
  wk.add({ "<leader>g", group = "Git" })
end

local vmap = function(mode, keymap, cmd, desc)
  if status then
    wk.add({ keymap, cmd, mode = mode, desc = desc })
  else
    vim.keymap.set(mode, keymap, cmd, { desc = desc })
  end
end

-- Fugitive config and remaps
vmap("n", "<leader>gs", vim.cmd.Git, "Git status (Fugitive)")
vmap("n", "<leader>gb", "<cmd>Git blame<cr>", "Git blame")
vmap("n", "<leader>gds", "<cmd>Gdiffsplit<cr>", "Git diff split")

-- Gitsigns config and remaps
require('gitsigns').setup {
  signs = {
    add = { text = "│" },
    change = { text = "│" },
    delete = { text = "_" },
    topdelete = { text = "‾" },
    changedelete = { text = "~" },
  },
  on_attach = function(bufnr)
    local gs = package.loaded.gitsigns

    local function map(mode, l, r, desc)
      if status then
        wk.add({ l, r, mode = mode, buffer = bufnr, desc = desc })
      else
        vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
      end
    end

    -- Navigation
    map("n", "]h", gs.next_hunk, "Next hunk")
    map("n", "[h", gs.prev_hunk, "Prev hunk")

    -- Actions
    -- Hunk (stage/reset)
    map("n", "<leader>ghs", gs.stage_hunk, "Stage hunk")
    map("n", "<leader>ghu", gs.undo_stage_hunk, "Undo stage hunk")
    map("n", "<leader>ghr", gs.reset_hunk, "Reset hunk")
    map("v", "<leader>ghs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Stage hunk")
    map("v", "<leader>ghr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Reset hunk")
    map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
    -- Buffer
    map("n", "<leader>gS", gs.stage_buffer, "Stage buffer")
    map("n", "<leader>gR", gs.reset_buffer, "Reset buffer")
    -- Line
    map("n", "<leader>gB", function() gs.blame_line({ full = true }) end, "Blame line")
    -- This
    map("n", "<leader>gd", gs.diffthis, "Diff this")
    map("n", "<leader>gD", function() gs.diffthis("~") end, "Diff this ~")
    -- Toggle
    map("n", "<leader>gtb", gs.toggle_current_line_blame, "Toggle blame")
  end,
}
