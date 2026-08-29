return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	config = function()
		require("neo-tree").setup({
			filesystem = {
				filtered_items = {
					visible = true,
					hide_dotfiles = false,
					hide_gitignored = false,
				},
				follow_current_file = { enabled = true },
				-- Prevent neo-tree from opening files in special windows
				-- (terminal, Trouble, quickfix, the tree itself, etc.).
				open_files_do_not_replace_types = { "terminal", "Trouble", "qf", "edgy", "fidget", "neo-tree" },
			},
			window = {
				position = "left",
				width = 30,
				mappings = {
					["<cr>"] = "open",
					["o"] = "open",
					["s"] = "open_split",
					["v"] = "open_vsplit",
				},
			},
		})
	end,
}
