local M = {}

local spec = require("infra.spec")

local function on_attach(_, bufnr)
	local map = function(lhs, rhs, desc)
		vim.keymap.set("n", lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
	end

	map("gd", vim.lsp.buf.definition, "LSP: go to definition")
	map("gD", vim.lsp.buf.declaration, "LSP: go to declaration")
	map("gr", vim.lsp.buf.references, "LSP: references")
	map("gi", vim.lsp.buf.implementation, "LSP: implementation")
	map("K", vim.lsp.buf.hover, "LSP: hover")
	map("<leader>rn", vim.lsp.buf.rename, "LSP: rename")
	map("<leader>ca", vim.lsp.buf.code_action, "LSP: code action")
	map("<leader>e", vim.diagnostic.open_float, "Diagnostics: float")
	map("[d", vim.diagnostic.goto_prev, "Diagnostics: previous")
	map("]d", vim.diagnostic.goto_next, "Diagnostics: next")
end

function M.setup()
	local capabilities = vim.lsp.protocol.make_client_capabilities()
	local ok_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
	if ok_cmp then
		capabilities = cmp_lsp.default_capabilities(capabilities)
	end

	for _, server in ipairs(spec.lsp_servers) do
		vim.lsp.config(server.name, {
			cmd = server.cmd,
			filetypes = server.filetypes,
			root_markers = server.root_markers,
			on_attach = on_attach,
			capabilities = capabilities,
			settings = server.settings,
		})

		vim.lsp.enable(server.name)
	end

	vim.diagnostic.config({
		virtual_text = false,
		severity_sort = true,
		underline = true,
		update_in_insert = false,
		float = { border = "rounded", source = "if_many" },
	})
end

return M
