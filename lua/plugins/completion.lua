local M = {}

local function machine_config()
	local ok, machine = pcall(require, "machine.local")
	if ok and type(machine) == "table" then
		return machine
	end

	return {}
end

function M.setup()
	local cmp = require("cmp")
	local machine = machine_config()

	local has_copilot_cmp, copilot_cmp = pcall(require, "copilot_cmp.comparators")
	local comparators = {
		cmp.config.compare.offset,
		cmp.config.compare.exact,
		cmp.config.compare.score,
		cmp.config.compare.recently_used,
		cmp.config.compare.kind,
		cmp.config.compare.length,
		cmp.config.compare.order,
	}

	if has_copilot_cmp then
		table.insert(comparators, 1, copilot_cmp.prioritize)
	end

	local sources = {
		{ name = "nvim_lsp" },
		{ name = "path" },
		{ name = "buffer" },
	}

	if machine.enable_copilot then
		table.insert(sources, 1, { name = "copilot", group_index = 1 })
	end

	cmp.setup({
		completion = {
			completeopt = "menu,menuone,noinsert",
		},
		snippet = {
			expand = function(args)
				vim.snippet.expand(args.body)
			end,
		},
		mapping = cmp.mapping.preset.insert({
			["<C-Space>"] = cmp.mapping.complete(),
			["<CR>"] = cmp.mapping.confirm({ select = true }),
			["<Tab>"] = cmp.mapping(function(fallback)
				if cmp.visible() then
					cmp.select_next_item()
				else
					fallback()
				end
			end, { "i", "s" }),
			["<S-Tab>"] = cmp.mapping(function(fallback)
				if cmp.visible() then
					cmp.select_prev_item()
				else
					fallback()
				end
			end, { "i", "s" }),
		}),
		sources = cmp.config.sources(sources),
		sorting = {
			comparators = comparators,
		},
	})

	cmp.setup.cmdline({ "/", "?" }, {
		mapping = cmp.mapping.preset.cmdline(),
		sources = {
			{ name = "buffer" },
		},
	})

	cmp.setup.cmdline(":", {
		mapping = cmp.mapping.preset.cmdline(),
		sources = cmp.config.sources({
			{ name = "path" },
		}, {
			{ name = "cmdline" },
		}),
	})
end

return M
