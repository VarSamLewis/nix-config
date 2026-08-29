return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").setup({
			ensure_installed = {
				"lua",
				"nix",
				"python",
				"go",
				"rust",
				"c",
				"cpp",
				"javascript",
				"typescript",
				"tsx",
				"json",
				"yaml",
				"toml",
				"bash",
				"markdown",
				"markdown_inline",
				"vim",
				"vimdoc",
				"query",
			},
			highlight = { enable = true },
			indent = { enable = true },
		})
	end,
}
