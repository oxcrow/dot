return {
	"folke/zen-mode.nvim",
	cmd = "ZenMode",
	opts = {
		window = {
			width = 60, -- This forces your text area to exactly 80 characters wide!
			options = {
				wrap = true, -- Ensures soft wrap is turned on
				linebreak = true, -- Prevents words from breaking in half
			},
		},
	},
}
