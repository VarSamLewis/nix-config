local M = {}

local theme_file = vim.fn.stdpath("config") .. "/theme.txt"

function M.resolve_theme()
	local name = "tokyonight-night"
	if vim.fn.filereadable(theme_file) == 1 then
		local lines = vim.fn.readfile(theme_file)
		if #lines > 0 then
			local t = lines[1]
			if t == "tokyo-night" then
				name = "tokyonight-night"
			elseif t == "kanagawa-dragon" then
				name = "kanagawa-dragon"
			elseif t == "gruvbox" then
				name = "gruvbox"
			elseif t == "rose-pine-dawn" then
				name = "rose-pine-dawn"
			end
		end
	end
	return name
end

function M.apply_theme()
	vim.cmd.colorscheme(M.resolve_theme())
end

return M
