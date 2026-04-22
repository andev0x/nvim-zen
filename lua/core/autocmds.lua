local group = vim.api.nvim_create_augroup("nvim_zen", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
	group = group,
	desc = "Highlight yanked text",
	callback = function()
		vim.highlight.on_yank({ timeout = 120 })
	end,
})

vim.api.nvim_create_autocmd({ "CursorHold", "InsertLeave" }, {
	group = group,
	desc = "Show diagnostics under cursor",
	callback = function()
		if vim.api.nvim_get_mode().mode ~= "n" then
			return
		end

		vim.diagnostic.open_float(nil, {
			scope = "cursor",
			focus = false,
			source = "if_many",
			close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
		})
	end,
})
