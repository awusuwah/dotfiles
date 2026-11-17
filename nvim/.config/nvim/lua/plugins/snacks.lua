return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,

  init = function()
    local C = require("field-os.palette")

    local function apply_colors()
      local hl = vim.api.nvim_set_hl

      hl(0, "SnacksDashboardNormal", {
        fg = C.primary,
        bg = C.base,
      })

      hl(0, "SnacksDashboardHeader", {
        fg = C.signal,
        bold = true,
      })

      hl(0, "SnacksDashboardKey", {
        fg = C.signal,
        bold = true,
      })

      hl(0, "SnacksDashboardDesc", {
        fg = C.primary,
      })

      hl(0, "SnacksDashboardIcon", {
        fg = C.muted,
      })

      hl(0, "SnacksDashboardSpecial", {
        fg = C.signal,
      })

      hl(0, "SnacksDashboardFooter", {
        fg = C.active,
      })
    end

    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = apply_colors,
    })

    apply_colors()
  end,

  opts = function(_, opts)
    opts.dashboard = require("field-os.dashboard")
  end,
}
