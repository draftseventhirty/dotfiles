return {
	"NeogitOrg/neogit",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"sindrets/diffview.nvim",
	},
	opts = {
		kind = "vsplit",
		integrations = {
			diffview = true,
		},
	},
	config = function(_, opts)
		require("neogit").setup(opts)

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "NeogitStatus",
			callback = function()
				vim.cmd("wincmd L") -- Dock to the far right
				vim.api.nvim_win_set_width(0, 20) -- Force width to 20 columns
				vim.wo.winfixwidth = true -- Prevent Neovim from auto-resizing it when opening/closing other splits
			end,
		})
	end,
	keys = {
		{ "<leader>gg", "<cmd>Neogit<cr>", desc = "Open Right Git Sidebar" },
	},
}
