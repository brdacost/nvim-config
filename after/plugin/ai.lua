local status, wk = pcall(require, "which-key")

local vmap = function(mode, keymap, cmd, desc)
  if status then
    wk.add({ keymap, cmd, mode = mode, desc = desc })
  else
    vim.keymap.set(mode, keymap, cmd, { desc = desc })
  end
end

if status then
  wk.add({ "<leader>a", group = "AI", icon = "" })
end

vmap({ "n", "v" }, "<leader>ai", "<cmd>CodeCompanionChat Toggle<cr>", "AI Chat toggle")
vmap({ "n", "v" }, "<leader>aa", "<cmd>CodeCompanionActions<cr>", "AI Actions")
vmap({ "n", "v" }, "<leader>ac", "<cmd>CodeCompanionChat<cr>", "AI Chat new")
vmap("v", "<leader>ae", "<cmd>CodeCompanion /explain<cr>", "AI Explain")
vmap("v", "<leader>af", "<cmd>CodeCompanion /fix<cr>", "AI Fix")
vmap("v", "<leader>ar", "<cmd>CodeCompanion /refactor<cr>", "AI Refactor")

require("codecompanion").setup({
  adapters = {
    acp = {
      claude_code = function()
        return require("codecompanion.adapters").extend("claude_code", {
          env = {
            CLAUDE_CODE_OAUTH_TOKEN = vim.env.CLAUDE_CODE_OAUTH_TOKEN,
          },
        })
      end,
    },
  },
  interactions = {
    chat = {
      agent = "claude_code"
    },
    cli = {
      agent = "claude_code",
      agents = {
        claude_code = {
          cmd = "claude",
          args = {},
          description = "Claude Code CLI",
          provider = "terminal",
        },
      },
    },
  },
  strategies = {
    chat = {
      adapter = "claude_code",
    },
    inline = {
      adapter = "claude_code",
    },
    cmd = {
      adapter = "claude_code",
    },
  },

  display = {
    chat = {
      window = {
        layout = "vertical", -- vertical|horizontal|float
        width = 0.4,
      },
    },
  },

  opts = {
    log_level = "ERROR",
    send_code = true, -- Send code context to LLM
  },
})
