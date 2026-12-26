return {
	{
		"brenoprata10/nvim-highlight-colors",
		opts = {
			render = "background", -- "background", "foreground", or "virtual"
			virtual_symbol = "■",
			virtual_symbol_position = "inline", -- "inline", "eol", or "eow"
			enable_hex = true,
			enable_short_hex = true,
			enable_rgb = true,
			enable_hsl = true,
			enable_ansi = true,
			enable_hsl_without_function = true,
			enable_var_usage = true,
			enable_named_colors = true,
			enable_tailwind = false, -- Set to true if you use Tailwind CSS
		},
	},
}
