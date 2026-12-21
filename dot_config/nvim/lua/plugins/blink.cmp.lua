return {
	"saghen/blink.cmp",
	version = "1.*",
	opts = {
		keymap = {
			-- Map the physical key shortcuts to their respective actions
			["<C-space>"] = { "show", "fallback" },
			["<C-e>"] = { "hide", "fallback" },
			["<Tab>"] = { "accept", "fallback" },
			["<Up>"] = { "select_prev", "fallback" },
			["<S-Tab>"] = { "select_prev", "fallback" },
			["<Down>"] = { "select_next", "fallback" },
		},
		cmdline = {
			enabled = true,
			keymap = { preset = "cmdline" }, -- Uses Tab/Shift-Tab to navigate the command menu
			completion = {
				menu = { auto_show = true }, -- Automatically pops up as soon as you type ':'
			},
		},
	},
}
