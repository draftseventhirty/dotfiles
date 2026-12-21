return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		bigfile = { enabled = true },
		quickfile = { enabled = true },
	},
	config = function(_, opts)
		require("snacks").setup(opts)

		-- Paste your custom explorer autocmds here
	end,
}
