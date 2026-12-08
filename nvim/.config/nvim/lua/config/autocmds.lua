-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

local autocmd = vim.api.nvim_create_autocmd

-- Skip dashboard if nvim is opened with a directory
autocmd("VimEnter", {
  callback = function()
    -- Check if the first argument is a directory (like '.')
    if vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
      -- 1. Open Snacks Explorer safely
      local pcall_success, snacks = pcall(require, "snacks")
      if pcall_success then
        snacks.picker.explorer()
      end
      
      -- 2. Find and delete any dashboard buffer so it's not sitting in the background
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        local ft = vim.bo[buf].filetype
        if ft == "nvdash" or ft == "snacks_dashboard" then
          vim.api.nvim_buf_delete(buf, { force = true })
        end
      end
    end
  end,
})

-- Markdown specific settings for prose writing
autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.conceallevel = 2
  end,
})

-- Global Color Tweaks (Catppuccin Mocha)
local function apply_global_highlights()
  local highlights = {
    Normal = { bg = "#1E1D2D" },
    NormalNC = { bg = "#1E1D2D" },
    NormalFloat = { bg = "#1E1D2D" },
    FloatBorder = { fg = "#313244", bg = "#1E1D2D" },
    SignColumn = { bg = "#1E1D2D" },
    LineNr = { fg = "#585b70", bg = "#1E1D2D" },
    CursorLineNr = { fg = "#89b4fa", bg = "#1E1D2D", bold = true },
    WhichKey = { bg = "#1E1D2D" },
    WhichKeyFloat = { bg = "#1E1D2D" },
    -- Git signs in the sign column
    GitSignsAdd = { fg = "#a6e3a1", bg = "#1E1D2D" },
    GitSignsChange = { fg = "#f9e2af", bg = "#1E1D2D" },
    GitSignsDelete = { fg = "#f38ba8", bg = "#1E1D2D" },
    -- MiniIcons: Catppuccin Mocha palette for vibrant file icons
    MiniIconsAzure = { fg = "#74c7ec" },  -- sapphire
    MiniIconsBlue = { fg = "#89b4fa" },   -- blue
    MiniIconsCyan = { fg = "#94e2d5" },   -- teal
    MiniIconsGreen = { fg = "#a6e3a1" },  -- green
    MiniIconsGrey = { fg = "#cdd6f4" },   -- text
    MiniIconsOrange = { fg = "#fab387" }, -- peach
    MiniIconsPurple = { fg = "#cba6f7" }, -- mauve
    MiniIconsRed = { fg = "#f38ba8" },    -- red
    MiniIconsYellow = { fg = "#f9e2af" }, -- yellow
  }

  for group, settings in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, settings)
  end
end

-- Apply immediately on startup/config load
apply_global_highlights()

-- Re-apply on colorscheme load/change
autocmd("ColorScheme", {
  callback = apply_global_highlights,
})

-- Browser-Embedded Firenvim UI Stripping
autocmd("UIEnter", {
  callback = function()
    local chan_info = vim.api.nvim_get_chan_info(vim.v.event.chan)
    local client = chan_info and chan_info.client
    
    if client and client.name == "firenvim" then
      -- 1. Turn off heavy UI elements for the tiny browser window
      vim.opt.laststatus = 0     -- Hide statusline
      vim.opt.showtabline = 0    -- Hide tabline
      vim.opt.number = false     -- Disable numbers for clean document typing
      vim.opt.relativenumber = false

      -- 2. Adjust wrap settings for readable prose
      vim.opt.wrap = true
      vim.opt.linebreak = true
    end
  end,
})
