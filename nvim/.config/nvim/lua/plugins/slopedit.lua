-- return {
-- 	"emezeske/paredit.vim",
-- 	ft = { "clojure", "fennel", "scheme", "lisp", "no" },
-- 	config = function()
-- 		-- Enable paredit on your custom "no" filetype
-- 		vim.api.nvim_create_autocmd("FileType", {
-- 			pattern = { "no" },
-- 			callback = function()
-- 				vim.fn["PareditInitBuffer"]()
-- 			end,
-- 		})
-- 	end,
-- }

return {
	"guns/vim-sexp",
	ft = { "clojure", "fennel", "scheme", "lisp", "no" },
	init = function()
		-- Enable vim-sexp on your "no" filetype
		vim.g.sexp_filetypes = "clojure,scheme,lisp,timl,fennel,janet,no"
	end,
	config = function()
		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "clojure", "fennel", "scheme", "lisp", "no" },
			callback = function(ev)
				-- Move/swap element forward (Alt-j) and backward (Alt-k)
				vim.keymap.set("n", "<M-j>", "<Plug>(sexp_swap_element_forward)", { buffer = ev.buf, remap = true })
				vim.keymap.set("n", "<M-k>", "<Plug>(sexp_swap_element_backward)", { buffer = ev.buf, remap = true })
			end,
		})
	end,
}
