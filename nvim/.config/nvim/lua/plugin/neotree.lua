return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		sources = { "filesystem", "buffers", "git_status" },
		window = {
			position = "left",
			width = 30,
			auto_expand_width = false, -- Use the width I specify, dumb machine.
			mappings = {
				["<cr>"] = "open",
				["a"] = "add",
				["d"] = "delete",
				["r"] = "rename",
				["R"] = "refresh",
				["?"] = "show_help",
			},
		},
		filesystem = {
			follow_current_file = { enabled = true },
			use_libuv_file_watcher = true, -- Auto-refresh when file changes
			filtered_items = {
				hide_dotfiles = true,
				hide_gitignored = true,
			},
		},
		rendering = {
			max_indent = 40,
		},
	},
}
