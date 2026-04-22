local M = {}

local function machine_config()
	local ok, machine = pcall(require, "machine.local")
	if ok and type(machine) == "table" then
		return machine
	end

	return {}
end

function M.setup()
	local add = MiniDeps.add
	local later = MiniDeps.later
	local machine = machine_config()

	later(function()
		add({ source = "hrsh7th/nvim-cmp" })
		add({ source = "hrsh7th/cmp-nvim-lsp" })
		add({ source = "hrsh7th/cmp-buffer" })
		add({ source = "hrsh7th/cmp-path" })
		add({ source = "hrsh7th/cmp-cmdline" })

		if machine.enable_copilot then
			add({ source = "zbirenbaum/copilot.lua" })
			add({ source = "zbirenbaum/copilot-cmp" })
			require("plugins.copilot").setup()
		end

		require("plugins.completion").setup()

		add({ source = "neovim/nvim-lspconfig", checkout = "v2.8.0" })
		require("infra.lsp").setup()
	end)

	later(function()
		add({ source = "nvim-treesitter/nvim-treesitter", checkout = "v0.10.0" })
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
