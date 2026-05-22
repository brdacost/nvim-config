local harpoon = require('harpoon')
harpoon:setup({})

-- basic telescope configuration
local status, wk = pcall(require, "which-key")

if not status then
  return
end

wk.add({ "<leader>h", group = "Harpoon", icon = "󰱼" })

-- If telescope UI is wanted
--[[
local conf = require("telescope.config").values

local function toggle_telescope(harpoon_files)
  local file_paths = {}
  for _, item in ipairs(harpoon_files.items) do
    table.insert(file_paths, item.value)
  end

  require("telescope.pickers").new({}, {
    prompt_title = "Harpoon",
    finder = require("telescope.finders").new_table({
      results = file_paths,
    }),
    previewer = conf.file_previewer({}),
    sorter = conf.generic_sorter({}),
  }):find()
end

wk.add({ "<leader>hh", function()
  toggle_telescope(harpoon:list())
end, desc = "Open harpoon window" })
]]

-- If harpoon UI is wanted
wk.add({
  "<leader>hh",
  function()
    harpoon.ui:toggle_quick_menu(harpoon:list())
  end,
  mode = "n",
  desc = "Menu"
})

wk.add({
  "<leader>ha",
  function()
    harpoon:list():add()
  end,
  desc = "Add Buffer",
  mode = "n"
})

wk.add({ "<leader>h1", function() harpoon:list():select(1) end, desc = "Buffer 1", mode = "n" })
wk.add({ "<leader>h2", function() harpoon:list():select(2) end, desc = "Buffer 2", mode = "n" })
wk.add({ "<leader>h3", function() harpoon:list():select(3) end, desc = "Buffer 3", mode = "n" })
wk.add({ "<leader>h4", function() harpoon:list():select(4) end, desc = "Buffer 4", mode = "n" })

-- Toggle previous & next buffers stored within Harpoon list
wk.add({ "<leader>hb", function() harpoon:list():prev() end, desc = "Prev", mode = "n" })
wk.add({ "<leader>hn", function() harpoon:list():next() end, desc = "Next", mode = "n" })
