require("nvchad.configs.lspconfig").defaults()

local on_attach = require("nvchad.configs.lspconfig").on_attach
-- local on_init = require("nvchad.configs.lspconfig").on_init
local capabilities = require("nvchad.configs.lspconfig").capabilities

local lspconfig = vim.lsp.config


-- golang
lspconfig.gopls = {
  on_attach = on_attach,
  capabilities = capabilities,
  cmd = { "gopls", "serve" },
  filetypes = { "go", "gomod", "gowork", "gotmpl" },
  -- root_dir = lspconfi.util.root_pattern("go.work", "go.mod", ".git"),
  root_dir = vim.fs.root(0, {"go.work", "go.mod", ".git"}),
  settings = {
    gopls = {
      completeUnimported = true,
      usePlaceholders = true,
      analyses = {
        unusedparams = true,
      },
      staticcheck = true,
    },
  },
}
vim.lsp.enable("gopls")

-- Lua LSP setup
lspconfig.lua_ls = {
  settings = {
    Lua = {
      format = {
        enable = true,
      },
    },
  },
  on_attach = function(client, bufnr)
    if client.server_capabilities.documentFormattingProvider then
      vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.format({ async = false })
        end,
      })
    end
  end
}
vim.lsp.enable("lua_ls")
