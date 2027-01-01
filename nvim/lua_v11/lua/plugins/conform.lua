-- Formatting (replaces null-ls) >>>>>>>>>>>>>>>>>>>>>>>>>>>
-- formatters are installed with Mason: :MasonInstall stylua prettierd black shfmt djlint

local prettier = { "prettierd" }

return {
	"stevearc/conform.nvim",
	event = "BufWritePre",
	cmd = "ConformInfo",
	dependencies = { "williamboman/mason.nvim" }, -- puts Mason's bin dir on PATH
	init = function()
		-- <Esc> closes the :ConformInfo window (q and <C-c> already do)
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("user_conform_info", { clear = true }),
			pattern = "conform-info",
			callback = function(ev)
				vim.keymap.set("n", "<Esc>", "<cmd>close<CR>", { buffer = ev.buf, nowait = true, silent = true })
			end,
		})
	end,
	keys = {
		{
			"<Leader>f",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = { "n", "x" },
			desc = "Format buffer / selection",
		},
	},
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "black" },
			sh = { "shfmt" },
			bash = { "shfmt" },
			htmldjango = { "djlint" },
			javascript = prettier,
			javascriptreact = prettier,
			typescript = prettier,
			typescriptreact = prettier,
			css = prettier,
			scss = prettier,
			html = prettier,
			json = prettier,
			jsonc = prettier,
			yaml = prettier,
			markdown = prettier,
		},
		-- format on save; use the LSP server's formatter when no formatter is listed above
		format_on_save = {
			timeout_ms = 3000, -- prettierd's first run starts a daemon (~1s)
			lsp_format = "fallback",
		},
	},
}
