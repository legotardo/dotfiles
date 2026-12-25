local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local lockfile = vim.fn.stdpath("config") .. "/lazy-lock.json"

if vim.fn.filewritable(lockfile) == 0 and vim.uv.fs_stat(lockfile) then
  local source = lockfile
  lockfile = vim.fn.stdpath("state") .. "/lazy-lock.json"
  vim.fn.mkdir(vim.fn.stdpath("state"), "p")
  vim.fn.writefile(vim.fn.readfile(source), lockfile)
end

require("lazy").setup({
  spec = { { import = "plugins" } },
  lockfile = lockfile,
  install = { colorscheme = { "habamax" } },
  checker = { enabled = true },
})