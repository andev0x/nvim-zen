local M = {}

local spec = require("infra.spec")

function M.setup()
	require("nvim-treesitter.configs").setup({
		highlight = { enable = true },
		indent = { enable = true },
		auto_install = false,
		ensure_installed = {},
	})

	local missing = {}
	local has_parser = require("nvim-treesitter.parsers").has_parser
	for _, lang in ipairs(spec.treesitter_languages) do
		if not has_parser(lang) then
			table.insert(missing, lang)
		end
	end

	if #missing > 0 then
		vim.schedule(function()
			vim.notify(
				"nvim-zen missing Treesitter parsers: " .. table.concat(missing, ", "),
				vim.log.levels.ERROR
			)
		end)
	end
end

return M
