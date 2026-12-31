-- To jump around like a monkey
return {
	"sphamba/smear-cursor.nvim",
	event = "VeryLazy",
	cond = vim.g.neovide == nil,
	opts = {
		stiffness = 0.8,
		trailing_stiffness = 0.5,
	},
}
