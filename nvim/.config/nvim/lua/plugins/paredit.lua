return {
	"julienvincent/nvim-paredit",
	ft = { "scheme", "racket", "clojure", "fennel", "lisp", "no" },
	config = function()
		local paredit = require("nvim-paredit")

		paredit.setup({
			filetypes = { "scheme", "racket", "clojure", "fennel", "lisp", "no" },

			-- Set to false if you want to completely disable the default >) and <( keys
			use_default_keys = true,

			keys = {
				-- Slurp & Barf (Home row Alt + h/l/j/k)
				["<M-l>"] = { paredit.api.slurp_forwards, "Slurp forwards" },
				["<M-h>"] = { paredit.api.barf_forwards, "Barf forwards" },
				["<M-H>"] = { paredit.api.slurp_backwards, "Slurp backwards" },
				["<M-L>"] = { paredit.api.barf_backwards, "Barf backwards" },

				-- Drag elements & forms left/right
				["<M-j>"] = { paredit.api.drag_element_forwards, "Drag element forwards" },
				["<M-k>"] = { paredit.api.drag_element_backwards, "Drag element backwards" },
				["<M-J>"] = { paredit.api.drag_form_forwards, "Drag form forwards" },
				["<M-K>"] = { paredit.api.drag_form_backwards, "Drag form backwards" },

				-- Unwrap / Raise (Leader keys)
				["<leader>ps"] = { paredit.api.splice_form, "Splice (unwrap) form" },
				["<leader>pr"] = { paredit.api.raise_form, "Raise form" },
				["<leader>pe"] = { paredit.api.raise_element, "Raise element" },
			},
		})

		vim.api.nvim_exec_autocmds("FileType", { buffer = 0 })
	end,
}
