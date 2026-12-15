return {
	-- 1. REPL & Swank Integration (SLIME equivalent for Neovim)
	{
		"monkoose/nvlime",
		dependencies = { "monkoose/parsley" },
		ft = { "lisp" },
		config = function()
			vim.g.nvlime_config = {
				implementation = "sbcl",
				-- Use a floating window for documentation/arglists
				autodoc = { enabled = true },
			}
		end,
	},

	-- 2. Structural Editing (Slurping, barfing, balanced parens)
	{
		"julienvincent/nvim-paredit",
		ft = { "lisp" },
		config = function()
			require("nvim-paredit").setup()
		end,
	},

	-- 3. Rainbow Parentheses (Crucial for reading nested S-expressions)
	{
		"HiPhish/rainbow-delimiters.nvim",
		ft = { "lisp" },
	},
}
