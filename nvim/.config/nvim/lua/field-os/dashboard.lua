return {
  enabled = true,
  width = 60,

  preset = {
    header = [[
      F / O S
      ──────────────────────────────────────────────
      FIELD OPERATING SYSTEM         SYS.002 / EDITOR
      DEVELOPMENT CONSOLE            REVISION A
      開発環境 / INITIALIZATION COMPLETE
      ────────────────────────────────────────────── 
    ]],
    keys = {
      {
        icon = "01",
        key = "f",
        desc = "FIND FILE / ファイル検索",
        action = ":Telescope find_files",
      },
      {
        icon = "02",
        key = "g",
        desc = "LIVE GREP / 全文検索",
        action = ":Telescope live_grep",
      },
      {
        icon = "03",
        key = "e",
        desc = "FILE EXPLORER / ディレクトリ",
        action = ":Neotree filesystem left",
      },
      {
        icon = "04",
        key = "l",
        desc = "LAZY / 怠け者",
        action = ":Lazy",
      },
      {
        icon = "05",
        key = "q",
        desc = "SHUTDOWN / 終了",
        action = ":qa"
      },
    },
  },

  formats = {
    key = function(item)
      return {
        { " [", hl = "special" },
        { item.key, hl = "key" },
        { "]", hl = "special" },
      }
    end,
  },

  sections = {
    { section = "header", padding = 2 },
    {
      text = {
        { "01 / OPERATIONS ──  操作", hl = "special" },
      },
      align = "center",
      padding = 1,
    },
    { section = "keys", gap = 1, padding = 1 },
    {
      text = {
        { "● ", hl = "special" },
        { "SYSTEM READY / 準備完了", hl = "footer" },
      },
      align = "center",
      padding = 1,
    },
    { section = "startup" },
  },
}
