return {
  "neovim/nvim-lspconfig",

  dependencies = {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
    "saghen/blink.cmp",
  },

  config = function()
    require("mason").setup()

    local servers = {
      "vue_ls",
      "vtsls",
      "tailwindcss",
      "eslint",
      "cssls",
      "html",
      "jsonls",
      "yamlls",
      "lua_ls",
      "gopls",
      "bashls",
    }

    require("config.lsp")

    require("mason-lspconfig").setup({
      ensure_installed = servers,
      automatic_enable = servers,
    })
  end,
}
