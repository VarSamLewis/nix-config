local theme = require("config.theme")
local theme_file = vim.fn.stdpath("config") .. "/theme.txt"

return {
	{ "folke/tokyonight.nvim", lazy = true },
	{ "rebelot/kanagawa.nvim", lazy = true },
	{ "ellisonleao/gruvbox.nvim", lazy = true },
	{ "rose-pine/neovim", name = "rose-pine", lazy = true },

	{
		"rktjmp/fwatch.nvim",
		config = function()
			require("fwatch").watch(theme_file, {
				on_event = function()
					vim.schedule(theme.apply_theme)
				end,
			})
			-- Apply theme now that all colorscheme plugins are available
			theme.apply_theme()
		end,
	},
}
