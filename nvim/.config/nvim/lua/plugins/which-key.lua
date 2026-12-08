return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "helix",
      sort = { "local", "order", "group", "alphanum" },
      win = {
        border = "single",
        padding = { 1, 2 },
        col = 1,
        width = 40,
        height = { min = 20, max = 50 },
      },
      layout = {
        columns = 1,
        align = "left",
        spacing = 3,
      },
      icons = {
        breadcrumb = "»",
        separator = "➜",
        group = "+",
        mapping = false,
      },
    },
  },
}
