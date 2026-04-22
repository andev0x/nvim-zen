local M = {}

function M.setup()
	local copilot = require("copilot")

	copilot.setup({
		suggestion = { enabled = false },
		panel = { enabled = false },
	})

	local ok, copilot_cmp = pcall(require, "copilot_cmp")
	if ok then
		copilot_cmp.setup()
	end
end

return M
