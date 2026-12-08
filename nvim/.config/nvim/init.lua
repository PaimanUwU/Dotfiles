-- disable deprecated warning
vim.g.deprecation_warnings = false
vim.deprecate = function() end

-- Add GOPATH/bin and Mason bin to PATH
local gopath = vim.fn.getenv("GOPATH")
if gopath == "" or gopath == vim.NIL then
  gopath = vim.fn.expand("$HOME/go")
end
vim.env.PATH = gopath .. "/bin:" .. vim.fn.stdpath("data") .. "/mason/bin:" .. vim.env.PATH

-- Map leader before lazy.nvim setup
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
