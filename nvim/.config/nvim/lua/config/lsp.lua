-- Shared capabilities
-- -------------------

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})



-- Language servers
-- ----------------

-- Lua
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
      },
    },
  },
})

-- Vue / Typescript
local vue_path = vim.fn.stdpath("data")
  .. "/mason/packages/vue-language-server"
  .. "/node_modules/@vue/language-server"

vim.lsp.config("vtsls", {
  filetypes = {
    "typescript",
    "javascript",
    "typescriptreact",
    "javascriptreact",
    "vue",
  },

  settings = {
    vtsls = {
      tsserver = {
        globalPlugins = {
          {
            name = "@vue/typescript-plugin",
            location = vue_path,
            languages = { "vue" },
            configNamespace = "typescript",
          },
        },
      },
    },
  },
})



-- Diagnostics
-- -----------

vim.diagnostic.config({
  virtual_text = true,
  underline = true,
  signs = true,
  severity_sort = true,
  update_in_insert = false,
  float = {
    border = "rounded",
  },
})



-- Keybinds
-- --------

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    local function map(key, action, desc)
      vim.keymap.set("n", key, action, {
        buffer = event.buf,
        desc = desc,
      })
    end

    -- Navigation
    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
    map("gr", vim.lsp.buf.references, "Find references")
    map("gi", vim.lsp.buf.implementation, "Go to implementation")
    map("gt", vim.lsp.buf.type_definition, "Go to type definition")

    -- Documentation
    map("K", function()
      vim.lsp.buf.hover({
        border = "rounded",
        max_width = 85,
        max_height = 22,
        focusable = true,
      })
    end, "Show documentation")

    -- Actions
    map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map("<leader>ca", vim.lsp.buf.code_action, "Code action")

    -- Diagnostics
    map("<leader>d", vim.diagnostic.open_float, "Show diagnostic")

    -- Inlay hints
    map("<leader>ih", function()
      local filter = { bufnr = event.buf }

      vim.lsp.inlay_hint.enable(
        not vim.lsp.inlay_hint.is_enabled(filter),
        filter
      )
    end, "Toggle inlay hints")
  end,
})




















-- Lua
vim.lsp.config("lua_ls", {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_markers = {
    ".luarc.json",
    ".luarc.jsonc",
    ".git",
  },

  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
      },
    },
  },
})
vim.lsp.enable("lua_ls")

-- Go
vim.lsp.config("gopls", {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gowork", "gotmpl" },
  root_markers = {
    "go.work",
    "go.mod",
    ".git"
  },
})
vim.lsp.enable("gopls")

-- Keybinds for LSPs
-- -----------------

-- Keybind: Go to definition\
local map = vim.keymap.set
map("n", "gd", vim.lsp.buf.definition, {
  desc = "Go to definition",
})

-- Keybind: Find references
map("n", "gr", vim.lsp.buf.references, {
  desc = "Find references",
})

-- Keybind: Show documentation
vim.keymap.set("n", "K", function()
  vim.lsp.buf.hover({
    border = "rounded",
    max_width = 85,
    max_height = 22,
    focusable = true,
  })
end, { desc = "Show documentation" })
