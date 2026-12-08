return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" },
    init = function()
      local set_hl = vim.api.nvim_set_hl

      -- Heading Backgrounds (Muted, sophisticated Catppuccin Mocha colors)
      set_hl(0, "RenderMarkdownH1Bg", { fg = "#89b4fa", bg = "#24273a", bold = true }) -- Soft Blue Tint
      set_hl(0, "RenderMarkdownH2Bg", { fg = "#a6e3a1", bg = "#252934", bold = true }) -- Soft Green Tint
      set_hl(0, "RenderMarkdownH3Bg", { fg = "#f9e2af", bg = "#2a2a32", bold = true }) -- Soft Yellow Tint
      set_hl(0, "RenderMarkdownH4Bg", { fg = "#f5c2e7", bg = "#292635", bold = true }) -- Soft Pink Tint
      set_hl(0, "RenderMarkdownH5Bg", { fg = "#94e2d5", bg = "#202734", bold = true }) -- Soft Teal Tint
      set_hl(0, "RenderMarkdownH6Bg", { fg = "#fab387", bg = "#2a2630", bold = true }) -- Soft Peach Tint

      -- Heading Icons/Foreground text matching the soft look
      set_hl(0, "RenderMarkdownH1", { fg = "#89b4fa", bold = true })
      set_hl(0, "RenderMarkdownH2", { fg = "#a6e3a1", bold = true })
      set_hl(0, "RenderMarkdownH3", { fg = "#f9e2af", bold = true })
      set_hl(0, "RenderMarkdownH4", { fg = "#f5c2e7", bold = true })
      set_hl(0, "RenderMarkdownH5", { fg = "#94e2d5", bold = true })
      set_hl(0, "RenderMarkdownH6", { fg = "#fab387", bold = true })

      -- Code blocks and tables overrides
      set_hl(0, "RenderMarkdownTableHead", { fg = "#89b4fa", bold = true })
      set_hl(0, "RenderMarkdownTableFill", { fg = "#313244" })
      set_hl(0, "RenderMarkdownCode", { bg = "#181825" })
    end,
    opts = {
      heading = {
        sign = false,
        position = "inline",
        width = "block",
        left_pad = 2,
        right_pad = 4,
        backgrounds = {
          "RenderMarkdownH1Bg",
          "RenderMarkdownH2Bg",
          "RenderMarkdownH3Bg",
          "RenderMarkdownH4Bg",
          "RenderMarkdownH5Bg",
          "RenderMarkdownH6Bg",
        },
        foregrounds = {
          "RenderMarkdownH1",
          "RenderMarkdownH2",
          "RenderMarkdownH3",
          "RenderMarkdownH4",
          "RenderMarkdownH5",
          "RenderMarkdownH6",
        },
      },
      anti_conceal = {
        enabled = true,
        disabled_modes = false,
        above = 0,
        below = 0,
        ignore = {
          code_background = true,
          indent = true,
          sign = true,
          virtual_lines = true,
        },
      },
    },
  },
}
