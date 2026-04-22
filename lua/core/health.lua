local M = {}

local spec = require("infra.spec")

local function missing_binaries()
	local missing = {}
	for _, bin in ipairs(spec.required_binaries()) do
		if vim.fn.executable(bin) == 0 then
			table.insert(missing, bin)
		end
	end
	return missing
end

function M.check(opts)
	opts = opts or {}
	local missing = missing_binaries()
	if #missing == 0 then
		return true
	end

	local message = table.concat({
		"Missing required system dependencies in PATH:",
		"  - " .. table.concat(missing, "\n  - "),
		"Install them with your OS package manager before starting Neovim.",
	}, "\n")

	if opts.notify then
		vim.schedule(function()
			vim.notify(message, vim.log.levels.WARN)
		end)
		return false, message
	end

	error(message)
end

function M.register_command()
	vim.api.nvim_create_user_command("ZenHealth", function()
		local missing = missing_binaries()
		if #missing == 0 then
			vim.notify("nvim-zen: all required dependencies are available", vim.log.levels.INFO)
			return
		end

		vim.notify("nvim-zen missing dependencies: " .. table.concat(missing, ", "), vim.log.levels.ERROR)
	end, { desc = "Show nvim-zen dependency health" })
end

return M
