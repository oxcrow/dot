local M = {
	dir = vim.fn.stdpath("config"),
	name = "wide",
	opts = {
		from_width = 2,
		to_width = 4,
	},
	config = function(_, opts)
		local ns = vim.api.nvim_create_namespace("wide")

		local function update_buffer(bufnr)
			bufnr = bufnr or vim.api.nvim_get_current_buf()
			if not vim.api.nvim_buf_is_valid(bufnr) then
				return
			end

			vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)

			if not vim.b[bufnr].wide_enabled then
				return
			end

			local ratio = opts.to_width / opts.from_width
			if ratio <= 1 then
				return
			end

			local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

			for row, line in ipairs(lines) do
				local leading_spaces = line:match("^( +)")
				if leading_spaces then
					local space_count = #leading_spaces
					local target_width = math.floor(space_count * ratio)
					local extra_spaces = target_width - space_count

					if extra_spaces > 0 then
						vim.api.nvim_buf_set_extmark(bufnr, ns, row - 1, space_count, {
							virt_text = { { string.rep(" ", extra_spaces), "Normal" } },
							virt_text_pos = "inline",
							hl_mode = "combine",
						})
					end
				end
			end
		end

		local function enable(bufnr)
			bufnr = bufnr or vim.api.nvim_get_current_buf()
			vim.b[bufnr].wide_enabled = true
			update_buffer(bufnr)
		end

		local function toggle(bufnr)
			bufnr = bufnr or vim.api.nvim_get_current_buf()
			vim.b[bufnr].wide_enabled = not vim.b[bufnr].wide_enabled
			update_buffer(bufnr)
		end

		local group = vim.api.nvim_create_augroup("Wide", { clear = true })

		vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
			group = group,
			pattern = "*.nim",
			callback = function(args)
				enable(args.buf)
			end,
		})

		vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "TextChangedI" }, {
			group = group,
			callback = function(args)
				if vim.b[args.buf].wide_enabled then
					update_buffer(args.buf)
				end
			end,
		})

		vim.api.nvim_create_user_command("WideToggle", function()
			toggle()
		end, {})
	end,
}
return {}
