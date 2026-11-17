local C = require("field-os.palette")

local function wide()
  return vim.o.columns >= 120
end

-- LSP operational status
local function has_lsp()
  return #vim.lsp.get_clients({
    bufnr = vim.api.nvim_get_current_buf(),
  }) > 0
end

local function lsp_status()
  if has_lsp() then
    return "● LSP / 接続"
  end

  return "○ LSP / 待機"
end

local function lsp_color()
  return {
    fg = has_lsp() and C.active or C.muted,
    bg = C.surface,
  }
end

-- Instrument-style file progress meter
local function progress()
  local current = vim.fn.line(".")
  local total = math.max(vim.fn.line("$"), 1)

  local ratio = current / total
  local filled = math.floor(ratio * 6)
  local empty = 6 - filled

  return string.rep("▰", filled)
    .. string.rep("▱", empty)
    -- "%%%%" -> "%%" in the output, which the statusline renders as a literal "%"
    .. string.format(" %02d%%%%", math.floor(ratio * 100))
end

-- Precise position readout
local function position()
  return string.format(
    "%03d:%02d",
    vim.fn.line("."),
    vim.fn.col(".")
  )
end

return {
  options = {
    theme = require("field-os.lualine"),
    globalstatus = true,
    icons_enabled = false,
    component_separators = "",
    section_separators = "",
  },

  sections = {
    lualine_a = {
      {
        "mode",
        fmt = function(mode)
          return "▌ " .. mode
        end,
        padding = { left = 1, right = 1 },
      },
    },

    lualine_b = {
      {
        function()
          return "[01] EDIT"
        end,
        color = {
          fg = C.primary,
          bg = C.elevated,
          gui = "bold",
        },
      },
    },

    lualine_c = {
      {
        "branch",
        fmt = function(branch)
          return "GIT / " .. branch
        end,
        color = { fg = C.muted, bg = C.surface },
        cond = wide
      },
      {
        "filename",
        path = 0,
        symbols = {
          modified = " [+]",
          readonly = " [RO]",
          unnamed = "[UNTITLED]",
          newfile = " [NEW]",
        },
        color = { fg = C.primary, bg = C.surface },
      },
    },

    lualine_x = {
      {
        "diagnostics",
        sources = { "nvim_diagnostic" },
        sections = { "error", "warn" },
        symbols = {
          error = "E:",
          warn = "W:",
        },
        diagnostics_color = {
          error = { fg = C.error },
          warn = { fg = C.warning },
        },
        colored = true,
      },
      {
        lsp_status,
        color = lsp_color,
        cond = wide,
      },
    },

    lualine_y = {
      {
        "filetype",
        colored = false,
        fmt = string.upper,
        color = {
          fg = C.secondary,
          bg = C.elevated,
        },
      },
      {
        progress,
        color = {
          fg = C.muted,
          bg = C.elevated,
        },
        cond = wide,
      },
    },

    lualine_z = {
      {
        position,
        color = {
          fg = C.primary,
          bg = C.raised,
          gui = "bold",
        },
      },
    },
  },

  inactive_sections = {
    lualine_c = { "filename" },
    lualine_x = { "location" },
  },
}
