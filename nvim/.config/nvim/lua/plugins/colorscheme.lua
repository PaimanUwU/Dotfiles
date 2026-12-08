return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavour = "mocha",
      color_overrides = {
        mocha = {
          base = "#1E1D2D",
          mantle = "#1E1D2D",
          crust = "#1E1D2D",
        },
      },
      transparent_background = false,
      custom_highlights = function(colors)
        return {
          Normal = { bg = colors.base },
          NormalNC = { bg = colors.base },
          NormalFloat = { bg = colors.base },
          FloatBorder = { fg = "#313244", bg = colors.base },
          SignColumn = { bg = colors.base },
          LineNr = { bg = colors.base },
          CursorLineNr = { bg = colors.base },
          WhichKey = { bg = colors.base },
          WhichKeyFloat = { bg = colors.base },
          -- Git signs
          GitSignsAdd = { fg = colors.green, bg = colors.base },
          GitSignsChange = { fg = colors.yellow, bg = colors.base },
          GitSignsDelete = { fg = colors.red, bg = colors.base },
          Visual = { bg = "#3e4452", fg = "NONE" },
          Comment = { italic = true },
        }
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
