return {
	"sphamba/smear-cursor.nvim",
	event = "VeryLazy",
	cond = vim.g.neovide == nil, -- Disables plugin if using Neovide GUI
	opts = {
		-- Optional: adjust animation physics (defaults are around 0.8 / 0.5)
		-- stiffness = 0.8,
		-- trailing_stiffness = 0.5,
	},
}
