-- Global Sets
vim.opt.syntax = "on"
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.number = true
vim.opt.smarttab = true
vim.opt.smartindent = true
vim.opt.hidden = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.encoding = "utf-8"
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.autoread = true
vim.opt.termguicolors = true

vim.o.relativenumber = true

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.cmd("filetype on")
vim.cmd("filetype plugin on")
vim.cmd("filetype indent on")

vim.api.nvim_set_option("clipboard", "unnamedplus")

vim.opt.clipboard = "unnamedplus"

if vim.env.SSH_TTY then
	local osc52 = require("vim.ui.clipboard.osc52")

	local function paste()
		return { vim.split(vim.fn.getreg('"'), "\n"), vim.fn.getregtype('"') }
	end

	vim.g.clipboard = {
		name = "OSC 52",
		copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
		paste = { ["+"] = paste, ["*"] = paste },
	}
end
