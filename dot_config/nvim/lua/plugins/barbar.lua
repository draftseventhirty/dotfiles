return {
	"romgrk/barbar.nvim",
	lazy = false, -- Forces barbar to load immediately on startup
	dependencies = {
		"lewis6991/gitsigns.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	init = function()
		vim.g.barbar_auto_setup = false
	end,
	opts = {
		animation = true,
		clickable = true,
		focus_on_close = "right",
		auto_hide = false, -- Ensures the tab bar stays visible even with only 1 file open
	},
	keys = {
		{ "<Tab>", "<Cmd>BufferNext<CR>", desc = "Next tab" },
		{ "<S-Tab>", "<Cmd>BufferPrevious<CR>", desc = "Previous tab" },
		{ "<leader>x", "<Cmd>BufferClose<CR>", desc = "Close tab" },
	},
}
