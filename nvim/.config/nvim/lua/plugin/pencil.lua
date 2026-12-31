-- To write beautiful prose with ease.
return {
	"preservim/vim-pencil",
	ft = { "markdown", "latex", "tex", "text", "gitcommit" },
	init = function()
		-- Enforce soft wrapping at column 60
		vim.g["pencil#wrapModeDefault"] = "soft"
		vim.g["pencil#textwidth"] = 60
		-- Prevent double spaces after periods
		vim.g["pencil#joinspaces"] = 0
	end,
	config = function()
		vim.cmd("Pencil")
	end,
}
