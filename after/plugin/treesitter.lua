require('nvim-treesitter').setup {
  -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
  install_dir = vim.fn.stdpath('data') .. '/site',
  ensure_installed = {
	  "help",
	  "bash",
	  "c",
	  "diff",
	  "html",
	  "htmldjango",
	  "javascript",
	  "jsdoc",
	  "json",
	  "lua",
	  "luadoc",
	  "luap",
	  "make",
	  "matlab",
	  "markdown",
	  "markdown_inline",
	  "nginx",
	  "printf",
	  "python",
	  "query",
	  "regex",
	  "rust",
	  "sql",
	  "toml",
	  "tsx",
	  "typescript",
	  "vim",
	  "vimdoc",
	  "xml",
	  "yaml",
	  "zsh",
  },
  indent = { enable = true }, ---@type lazyvim.TSFeat
  highlight = { enable = true }, ---@type lazyvim.TSFeat
  folds = { enable = true }, ---@type lazyvim.TSFeat
  auto_install = true,
  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = "<C-space>",
      node_incremental = "<C-space>",
      scope_incremental = false,
      node_decremental = "<bs>",
    },
  },
  textobjects = {
    select = {
      enable = true,
      lookahead = true,
      keymaps = {
        ["af"] = "@function.outer",
        ["if"] = "@function.inner",
        ["ac"] = "@class.outer",
        ["ic"] = "@class.inner",
        ["aa"] = "@parameter.outer",
        ["ia"] = "@parameter.inner",
      },
    },
    move = {
      enable = true,
      goto_next_start = {
        ["]f"] = "@function.outer",
        ["]c"] = "@class.outer",
      },
      goto_previous_start = {
        ["[f"] = "@function.outer",
        ["[c"] = "@class.outer",
      },
    },
  },
}
