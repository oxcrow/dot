vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = { "*.c", "*.h", "*.cc", ".hh" },
	callback = function()
		vim.lsp.buf.format({ timeout_ms = 2000 })
	end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = "*.nim",
	callback = function()
		-- vim.opt_local.conceallevel = 2
		-- vim.opt_local.concealcursor = "nv"
		-- vim.cmd([[syntax match ArrowConceal "let " conceal]])
		vim.cmd("setlocal expandtab tabstop=4 shiftwidth=4 softtabstop=4")
	end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = "*.no",
	callback = function()
		vim.opt.rtp:prepend(vim.fn.expand("~/work/code/no/std/ide/nvim/"))
		vim.cmd("runtime! syntax/no.vim")
		vim.cmd("runtime! ftplugin/no.lua")
		-- vim.keymap.set("i", ";;", "::", { buffer = true, silent = true })
		-- vim.opt_local.conceallevel = 2
		-- vim.opt_local.concealcursor = "n"
		-- vim.cmd([[syntax match ArrowConceal "{" conceal]])
		-- vim.cmd([[syntax match ArrowConceal "}" conceal]])
		-- vim.cmd("setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2")
		vim.cmd("setlocal expandtab tabstop=4 shiftwidth=4 softtabstop=4")
	end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = "*.on",
	callback = function()
		vim.lsp.start({
			name = "nols",
			cmd = { "go", "run", "-C", "/root/work/code/no/nox/", "-gcflags=./...=-N -l", ".", "--", "tool", "lsp" },
		})
		vim.keymap.set("i", ";;", "::", { buffer = true, silent = true })
		vim.cmd("setlocal expandtab tabstop=4 shiftwidth=4 softtabstop=4")
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "lisp", "clojure", "scheme", "fennel", "racket" },
	callback = function()
		vim.opt_local.indentexpr = "" -- disable the dumbfuck indenter that pushes to the right
		vim.opt_local.lisp = true
		vim.opt_local.lispwords:append("recurse")
	end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = { "*.c", "*.h" },
	command = "setlocal noexpandtab tabstop=4 shiftwidth=4 softtabstop=4",
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = { "*.l", "*.y" },
	command = "setlocal expandtab tabstop=4 shiftwidth=4 softtabstop=4 syntax=c",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "h", "c", "hh", "cc", "cpp" },
	callback = function()
		vim.opt_local.conceallevel = 2
		vim.opt_local.concealcursor = "nv"
		vim.cmd([[syntax match ArrowConceal "->" conceal cchar=. ]])
		vim.cmd([[syntax match ArrowConceal "\.m" conceal cchar=. ]])
		vim.cmd([[syntax match ArrowConceal "->m" conceal cchar=. ]])
	end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = { "*.f90", "*.f", "*.for", "*.f95", "*.F90" },
	callback = function()
		local cursor = vim.api.nvim_win_get_cursor(0)
		vim.api.nvim_command("%!fprettify --silent --indent=4 --whitespace=2 --strip-comments")
		pcall(vim.api.nvim_win_set_cursor, 0, cursor) -- So editor doesn't crash
	end,
})
