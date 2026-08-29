-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "

require("config.options")
require("config.keymaps")
require("config.autocmds")

require("lazy").setup("plugins")

-- LSP config must run after plugins are loaded so nvim-lspconfig and
-- cmp-nvim-lsp defaults are available.
require("config.lsp")
