--[[
## IMPORTANT:
Mason can only install tools that exist in its registry.
`prettier` vs `prettierd`, `sql-formatter` vs `sql_formatter`
The Mason name and the conform/nvim-lint name don't always match exactly.
If a name fails to install, run `:Mason`, search for the tool, and copy the exact package name
into `ensure_installed`.
]]
return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    build = ":MasonUpdate",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "lua_ls",
        "ts_ls",
        "pyright",
        "html",
        "cssls",
        "eslint",
        "bashls",
        "jsonls",
      },
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = {
        -- Linters (nvim-lint)
        "eslint_d",
        "ruff",
        "shellcheck",
        -- Formatters (conform.nvim)
        "stylua",
        "black",
        "isort",
        "prettierd",
        "prettier",
        "shfmt",
        "sql-formatter",
      },
      run_on_start = true,
    },
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
    },
    config = function()
      -- Diagnostic config
      vim.diagnostic.config({
        virtual_text = { prefix = "●" },
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        float = {
          border = "rounded",
          source = true,
        },
      })

      -- LSP keymaps (on attach)
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp_attach", { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
          end

          -- Navigation
          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("gr", vim.lsp.buf.references, "Go to references")
          map("gi", vim.lsp.buf.implementation, "Go to implementation")
          map("gt", vim.lsp.buf.type_definition, "Go to type definition")

          -- Info
          map("K", vim.lsp.buf.hover, "Hover documentation")
          map("<C-k>", vim.lsp.buf.signature_help, "Signature help")

          -- Actions
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>cf", function() vim.lsp.buf.format({ async = true }) end, "Format buffer")

          -- Workspace
          map("<leader>ws", vim.lsp.buf.workspace_symbol, "Workspace symbols")
        end,
      })

      -- Enable LSP servers (Neovim 0.12+ native way)
      local servers = {
        "lua_ls",
        "ts_ls",
        "pyright",
        "html",
        "cssls",
        "eslint",
        "bashls",
        "jsonls",
      }

      for _, server in ipairs(servers) do
        vim.lsp.enable(server)
      end
    end,
  },
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_fallback = true })
        end,
        mode = { "n", "v" },
        desc = "Format buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "black", "isort" },
        javascript = { "prettierd", "prettier", stop_after_first = true },
        typescript = { "prettierd", "prettier", stop_after_first = true },
        javascriptreact = { "prettierd", "prettier", stop_after_first = true },
        typescriptreact = { "prettierd", "prettier", stop_after_first = true },
        html = { "prettierd", "prettier", stop_after_first = true },
        css = { "prettierd", "prettier", stop_after_first = true },
        json = { "prettierd", "prettier", stop_after_first = true },
        sh = { "shfmt" },
        sql = { "sql_formatter" },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    },
  },

  -- Linters
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescriptreact = { "eslint_d" },
        python = { "ruff" },
        sh = { "shellcheck" },
      }

      -- The fix: skip linting unless the current buffer's filetype actually has a linter configured AND its binary exists.
      local function lint_current_buffer()
        local linters = lint.linters_by_ft[vim.bo.filetype]
        if not linters then return end
        for _, name in ipairs(linters) do
          local linter = lint.linters[name]
          local cmd = type(linter) == "table" and linter.cmd or nil
          if type(cmd) == "function" then cmd = cmd() end
          if cmd and vim.fn.executable(cmd) == 1 then
            lint.try_lint(name)
          else
            -- debugging print
            print("linter not found for " .. name)
          end
        end
      end

      vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("lint", { clear = true }),
        callback = lint_current_buffer,
      })

      vim.keymap.set("n", "<leader>cl", lint_current_buffer, { desc = "Trigger linting" })
    end,
  },
}
