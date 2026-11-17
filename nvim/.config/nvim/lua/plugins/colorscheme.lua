local C = require("field-os.palette")

return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  lazy = false,

  opts = {
    flavour = "mocha",

    -- Apply the Field/OS color palette
    color_overrides = {
      mocha = {
        base = C.base,
        mantle = C.surface,
        crust = C.base,

        surface0 = C.raised,
        surface1 = C.elevated,
        surface2 = C.border,

        text = C.primary,
        subtext1 = C.secondary,
        overlay0 = C.muted,

        peach = C.signal,
        green = C.active,
        yellow = C.warning,
        red = C.error,
      },
    },

    custom_highlights = function()
      return {
        CursorLine = { bg = C.surface },
        CursorLineNr = { fg = C.signal, bold = true },
        LineNr = { fg = C.muted },
        WinSeparator = { fg = C.border },
        Visual = { bg = C.raised },
      }
    end,

    float = {
      transparent = false,
      solid = false,
    },

    auto_integrations = true,
  },

  config = function(_, opts)
    require("catppuccin").setup(opts)
    vim.cmd.colorscheme("catppuccin")
  end,
}
