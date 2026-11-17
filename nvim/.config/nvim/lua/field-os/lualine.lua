local C = require("field-os.palette")

local function mode(accent)
  return {
    a = { fg = C.base, bg = accent, gui = "bold" },
    b = { fg = C.primary, bg = C.elevated },
    c = { fg = C.secondary, bg = C.surface },
  }
end

return {
  normal = mode(C.signal),
  insert = mode(C.active),
  visual = mode(C.warning),
  replace = mode(C.error),
  command = mode(C.signal),
  terminal = mode(C.active),

  inactive = {
    a = { fg = C.muted, bg = C.surface },
    b = { fg = C.muted, bg = C.surface },
    c = { fg = C.muted, bg = C.surface },
  },
}
