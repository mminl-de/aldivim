local vim = vim
vim.g.mapleader = " "

require "aldivim.lazy"
require "aldivim.opts" -- must be below lazy
require "aldivim.statusline" -- must be below opts
vim.schedule(function()
	require "aldivim.lsp" -- must be below lazy
	require "aldivim.keys"
end)
