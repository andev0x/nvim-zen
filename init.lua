local start_ns = vim.uv.hrtime()

if vim.fn.has("nvim-0.12") == 0 then
	error("nvim-zen requires Neovim 0.12+")
end

if vim.loader and vim.loader.enable then
	vim.loader.enable()
end

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local path_package = vim.fn.stdpath("data") .. "/site"
local mini_path = path_package .. "/pack/deps/start/mini.deps"

if not vim.uv.fs_stat(mini_path) then
	error(table.concat({
		"mini.deps is missing.",
		"Run bootstrap once:",
		("  %s/scripts/bootstrap.sh"):format(vim.fn.stdpath("config")),
		"Or install manually with:",
		(
			"  git clone --filter=blob:none --branch v0.17.0 https://github.com/echasnovski/mini.deps %s"
		):format(mini_path),
	}, "\n"))
end

vim.cmd.packadd("mini.deps")
require("mini.deps").setup({ path = { package = path_package } })

local health = require("core.health")
health.check({ notify = true })
health.register_command()
require("core.options")
require("core.keymaps")
require("core.autocmds")
require("infra.deps").setup()
require("core.startup").track(start_ns)
