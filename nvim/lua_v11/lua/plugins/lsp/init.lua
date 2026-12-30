return {
	{
		"williamboman/mason.nvim",
		cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonUninstall", "MasonLog" },
		opts = {
			ui = {
				border = "none",
				width = 1.0,
				height = 1.0,
			},
		},
	},
	{
		-- v2: also auto-enables every server Mason has installed (e.g. ts_ls)
		"williamboman/mason-lspconfig.nvim",
		lazy = true, -- loaded with nvim-lspconfig
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = { "lua_ls", "bashls", "pylsp", "cssls" },
		},
	},
	{
		-- provides the default server configs (lsp/*.lua) on the runtimepath
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "williamboman/mason.nvim", "williamboman/mason-lspconfig.nvim" },
		config = function()
			require("plugins.lsp.handlers").setup()

			-- applies to every server
			vim.lsp.config("*", {
				capabilities = require("cmp_nvim_lsp").default_capabilities(),
			})

			-- lua-language-server ------------------------------
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = { globals = { "vim" } },
						workspace = {
							library = vim.api.nvim_get_runtime_file("", true),
							checkThirdParty = false,
						},
						telemetry = { enable = false },
					},
				},
			})

			-- python-language-server ---------------------------
			vim.lsp.config("pylsp", {
				settings = {
					pylsp = {
						plugins = {
							pycodestyle = {
								ignore = { "W391", "E501" },
							},
						},
					},
				},
			})

			vim.lsp.enable({ "lua_ls", "cssls", "bashls", "pylsp" })
		end,
	},
}
