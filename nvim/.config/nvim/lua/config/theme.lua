-- Current hour of day
local hour = tonumber(os.date("%H"))

-- Set common themes
local light_theme = { "light", "bamboo" }
local dark_theme = { "light", "bamboo" }

if hour > 9 and hour < 17 then
	vim.o.background = light_theme[1]
	vim.cmd.colorscheme(light_theme[2])
else
	vim.o.background = dark_theme[1]
	vim.cmd.colorscheme(dark_theme[2])
end

local M = {}

M.themes = {
	"bamboo",
	"snow",
}

function M.pick()
	vim.ui.select(M.themes, { prompt = "Select Colorscheme Theme:" }, function(choice)
		if choice then
			vim.cmd.colorscheme(choice)
		end
	end)
end

vim.api.nvim_create_user_command("Themes", M.pick, {})
vim.keymap.set("n", "<leader>th", M.pick, { desc = "Select theme" })

return M
