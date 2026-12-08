-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Toggle Line Numbering
vim.keymap.set("n", "<leader>wn", function()
  local is_on = vim.opt.number:get()
  if is_on then
    vim.opt.number = false
    vim.opt.relativenumber = false
    print("Line numbers: OFF")
  else
    vim.opt.number = true
    vim.opt.relativenumber = true
    print("Line numbers: ON")
  end
end, { desc = "Window: Toggle Line Numbers" })

-- Vim/Tmux/Herdr Navigation
local function nav(wincmd, dir)
  local prev = vim.api.nvim_get_current_win()
  vim.cmd("wincmd " .. wincmd)
  if vim.api.nvim_get_current_win() ~= prev then
    return
  end
  if vim.env.HERDR_PANE_ID and vim.env.HERDR_PANE_ID ~= "" then
    local herdr = vim.env.HERDR_BIN_PATH
    if herdr == nil or herdr == "" then
      herdr = "herdr"
    end
    vim.fn.system({ herdr, "pane", "focus", "--direction", dir, "--current" })
  elseif vim.env.TMUX and vim.env.TMUX ~= "" then
    local tmux = { left = "Left", down = "Down", up = "Up", right = "Right" }
    pcall(vim.cmd, "TmuxNavigate" .. tmux[dir])
  end
end

vim.keymap.set("n", "<C-h>", function() nav("h", "left") end, { silent = true, noremap = true, desc = "Navigate Left" })
vim.keymap.set("n", "<C-j>", function() nav("j", "down") end, { silent = true, noremap = true, desc = "Navigate Down" })
vim.keymap.set("n", "<C-k>", function() nav("k", "up") end, { silent = true, noremap = true, desc = "Navigate Up" })
vim.keymap.set("n", "<C-l>", function() nav("l", "right") end, { silent = true, noremap = true, desc = "Navigate Right" })
