local M = {}

function M.setup()
	local telescope = require("telescope")
	local builtin = require("telescope.builtin")

	telescope.setup({
		defaults = {
			prompt_prefix = " > ",
			selection_caret = " > ",
			layout_strategy = "horizontal",
			layout_config = { preview_width = 0.55 },
			sorting_strategy = "ascending",
			file_ignore_patterns = { "%.git/" },
		},
		pickers = {
			find_files = { hidden = true },
		},
	})

	vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files", silent = true })
	vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep", silent = true })
	vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Buffers", silent = true })
	vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help tags", silent = true })
end

return M
