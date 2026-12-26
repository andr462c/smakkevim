return {
  "neovim/nvim-lspconfig",
  config = function()
    vim.lsp.config('markdown_oxide', {
      capabilities = {
        -- lets the server notice notes created or changed on disk
        workspace = { didChangeWatchedFiles = { dynamicRegistration = true } },
      },
    })

    vim.lsp.config('lua_ls', {
      settings = {
        Lua = {
          runtime = { version = "Neovim" },
          workspace = {
            library = vim.api.nvim_get_runtime_file("", true),
            checkThirdParty = false,
          },
          completion = { callSnippet = "Replace" },
          hint = { enable = true },
        },
      },
    })

    vim.lsp.config('rust_analyzer', {
      settings = {
        ["rust-analyzer"] = {
          cargo = { allFeatures = true },
          -- checkOnSave = { command = "clippy" },
        },
      },
    })

    vim.lsp.config('basedpyright', {
      settings = {
        basedpyright = {
          typeCheckingMode = "basic",
        },
      },
    })

    vim.lsp.config('clangd', {
      settings = {
        clangd = {
          fallbackFlags = { "-std=c++17" },
        },
      },
    })
  end,
}
