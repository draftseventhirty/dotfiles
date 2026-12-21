-- ~/.config/nvim/lua/plugins/lsp.lua
return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"saghen/blink.cmp",
		},
		config = function()
			-- 1. Setup Mason for packages that ARE musl-compatible (like formatters)
			require("mason").setup()
			require("mason-lspconfig").setup({
				-- EMPTY: Tells mason to leave your native lua_ls alone
				ensure_installed = {},
			})

			-- 2. Define standard buffer shortcuts when an LSP connects
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", {}),
				callback = function(ev)
					local opts = { buffer = ev.buf }
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts) -- Go to definition
					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts) -- Documentation popup
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- Global rename
					vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
				end,
			})

			-- 3. Hook up blink auto-completion rules
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			-- 4. Tell Neovim to load your Alpine native executable package
			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
					},
				},
			})
			vim.lsp.config("emmet_language_server", {
				filetypes = {
					"html",
					"css",
					"scss",
					"javascriptreact",
					"typescriptreact",
					"vue",
					"svelte",
				},
			})

			-- 5. Spin up the server global client handler
			vim.lsp.enable({ "lua_ls", "emmet_language_server" })
		end,
	},
}
