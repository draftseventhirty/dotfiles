return {
	"nvim-tree/nvim-tree.lua",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	lazy = false,
	opts = {
		view = {
			side = "left",
			width = 30,
		},
		renderer = {
			root_folder_label = false,
			icons = {
				show = { git = true, folder = true, file = true, folder_arrow = true },
			},
		},
		filters = {
			dotfiles = false,
		},
		actions = {
			open_file = {
				window_picker = { enable = false }, -- always open files in the last-used non-tree window
			},
		},
		update_focused_file = {
			enable = true, -- keep tree synced to current file, like neo-tree's follow_current_file
		},
		-- disable tree's own keymaps that would close/quit it
		on_attach = function(bufnr)
			local api = require("nvim-tree.api")
			api.config.mappings.default_on_attach(bufnr)
			local function noop() end
			vim.keymap.set("n", "q", noop, { buffer = bufnr })
			vim.keymap.set("n", "<Esc>", noop, { buffer = bufnr })
		end,
	},
	config = function(_, opts)
		require("nvim-tree").setup(opts)
		local api = require("nvim-tree.api")

		-- open on startup
		vim.api.nvim_create_autocmd("VimEnter", {
			callback = function()
				api.tree.open()
			end,
		})

		-- reopen immediately whenever the tree closes for any reason (:q, <C-w>q, etc)
		-- as long as we're not quitting neovim entirely
		api.events.subscribe(api.events.Event.TreeClose, function()
			vim.schedule(function()
				if #vim.api.nvim_list_wins() > 0 then
					api.tree.open()
				end
			end)
		end)

		-- if nvim-tree is the only window left, don't let it be the one that quits vim
		vim.api.nvim_create_autocmd("BufEnter", {
			nested = true,
			callback = function()
				local layout = vim.api.nvim_call_function("winlayout", {})
				if layout[1] == "leaf" and vim.bo[vim.api.nvim_win_get_buf(layout[2])].filetype == "NvimTree" then
					vim.cmd("quit")
				end
			end,
		})
	end,
}
