local M = {}

-- Diagnostics >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

local function setup_diagnostics()
	local sev = vim.diagnostic.severity
	vim.diagnostic.config({
		virtual_text = false,
		signs = {
			text = {
				[sev.ERROR] = "",
				[sev.WARN] = "",
				[sev.INFO] = "",
				[sev.HINT] = "",
			},
		},
		update_in_insert = true,
		underline = false,
		severity_sort = true,
		float = {
			focusable = false,
			style = "minimal",
			border = "rounded",
			source = true,
			header = "",
			prefix = "",
		},
	})
end

-- Keymaps (buffer-local, set when a server attaches) >>>>>

local float_opts = { border = "rounded", max_width = 60 }

local function lsp_keymaps(bufnr)
	local map = function(lhs, rhs)
		vim.keymap.set("n", lhs, rhs, { buffer = bufnr, silent = true })
	end
	map("gf", vim.lsp.buf.definition)
	map("gF", vim.lsp.buf.references)
	map("gd", vim.lsp.buf.declaration)
	map("gt", function() vim.lsp.buf.hover(float_opts) end)
	map("gr", vim.lsp.buf.rename)
	map("g;", vim.lsp.buf.implementation)
	map("gk", function() vim.diagnostic.jump({ count = -1, float = true }) end)
	map("gj", function() vim.diagnostic.jump({ count = 1, float = true }) end)
	map("gi", vim.diagnostic.open_float)

	vim.api.nvim_buf_create_user_command(bufnr, "Format", function()
		require("conform").format({ async = true, lsp_format = "fallback" })
	end, {})
end

-- Setup >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

M.setup = function()
	setup_diagnostics()

	-- Remove Neovim's default gr* LSP maps so `gr` (rename) fires without a timeoutlen delay
	for _, lhs in ipairs({ "grn", "gra", "grr", "gri", "grt", "grx" }) do
		pcall(vim.keymap.del, "n", lhs)
	end
	pcall(vim.keymap.del, "x", "gra")

	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
		callback = function(ev)
			local client = vim.lsp.get_client_by_id(ev.data.client_id)
			if not client then
				return
			end
			if client.name == "ts_ls" then
				client.server_capabilities.documentFormattingProvider = false
			end
			client.server_capabilities.semanticTokensProvider = nil
			lsp_keymaps(ev.buf)
		end,
	})
end

return M
