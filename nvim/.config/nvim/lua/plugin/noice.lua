return {
	"folke/noice.nvim",
	event = "VeryLazy", -- Lazy-load on startup so we don't waste time
	opts = {
		messages = {
			view = "mini",
			view_error = "mini",
			view_warn = "mini",
		},
		notify = { view = "mini" },
	},
	dependencies = {
		"MunifTanjim/nui.nvim",
		"rcarriga/nvim-notify",
	},
}
