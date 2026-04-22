local M = {}

function M.setup()
	local add = MiniDeps.add
	local later = MiniDeps.later

	later(function()
		add({ source = "neovim/nvim-lspconfig", checkout = "v2.8.0" })
		require("infra.lsp").setup()
	end)

	later(function()
		add({ source = "nvim-treesitter/nvim-treesitter", checkout = "v0.9.3" })
		require("plugins.treesitter").setup()
	end)

	later(function()
		add({ source = "nvim-lua/plenary.nvim", checkout = "v0.1.4" })
		add({ source = "nvim-telescope/telescope.nvim", checkout = "0.1.8" })
		require("plugins.telescope").setup()
	end)

	later(function()
		add({ source = "stevearc/conform.nvim", checkout = "v9.1.0" })
		require("plugins.format").setup()
	end)
end

return M
