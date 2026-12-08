return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function()
      -- Define your custom static background color
      local custom_bg = "#1E1D2D"

      return {
        options = {
          theme = "auto", -- Automatically matches whatever catppuccin flavor you use
          component_separators = "", -- Clear default thin lines
          section_separators = "", -- Clear default triangles
          disabled_filetypes = { statusline = { "dashboard", "alpha", "neo-tree" } },
          globalstatus = true,
        },
        sections = {
          -- Mode block
          lualine_a = {
            { "mode", separator = { left = "█", right = "█" } },
          },

          -- Filename block (with custom background)
          lualine_b = {
            { "filename", path = 1, color = { bg = custom_bg } },
          },

          -- Git block (with custom background)
          lualine_c = {
            { "branch", icon = "░", color = { bg = custom_bg } },
          },

          -- Diagnostics & LSP (with custom background)
          lualine_x = {
            {
              function()
                return require("lazyvim.util").lualine.cmp_source("nvim_lsp")
              end,
              cond = function()
                return package.loaded["noice"] == nil
              end,
              color = { bg = custom_bg },
            },
            { "diagnostics", color = { bg = custom_bg } },
          },

          -- Current Working Directory block (with custom background)
          lualine_y = {
            {
              function()
                return vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
              end,
              icon = " ",
              color = { bg = custom_bg },
            },
          },

          -- Cursor Location block
          lualine_z = {
            { "location", separator = { left = "█", right = "█" } },
          },
        },
      }
    end,
  },
}
