return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function()
      -- 1. Safely pull the theme from the catppuccin plugin directly
      local has_catppuccin, catppuccin_lualine = pcall(require, "catppuccin.lualine")
      local custom_theme = has_catppuccin and catppuccin_lualine or "auto"

      -- 2. Inject your preferred custom background color safely if it loaded
      local custom_bg = "#1E1D2D"
      if type(custom_theme) == "table" then
        custom_theme.normal.c.bg = custom_bg
        custom_theme.insert.c.bg = custom_bg
        custom_theme.visual.c.bg = custom_bg
        custom_theme.replace.c.bg = custom_bg
        custom_theme.command.c.bg = custom_bg
        custom_theme.inactive.c.bg = custom_bg
      end

      return {
        options = {
          theme = custom_theme,
          -- Your custom "block" separator style
          component_separators = { left = "█", right = "█" },
          section_separators = { left = "█", right = "█" },
          disabled_filetypes = { statusline = { "dashboard", "alpha", "neo-tree" } },
          globalstatus = true,
        },
        sections = {
          lualine_a = { { "mode", separator = { left = "█" }, right_padding = 2 } },
          lualine_b = { { "filename", path = 1 } },
          lualine_c = { { "branch", icon = "░" } },

          lualine_x = {
            {
              function()
                return require("lazyvim.util").lualine.cmp_source("nvim_lsp")
              end,
              cond = function()
                return package.loaded["noice"] == nil
              end,
            },
            { "diagnostics" },
          },
          lualine_y = {
            {
              function()
                return vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
              end,
              icon = " ",
            },
          },
          lualine_z = { { "location", separator = { right = "█" } } },
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = { "filename" },
          lualine_x = { "location" },
          lualine_y = {},
          lualine_z = {},
        },
      }
    end,
  },
}
