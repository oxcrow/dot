return {
	-- 1. Core Tree-sitter & Textobjects for CST selection/swapping
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
		config = function()
			require("nvim-treesitter.configs").setup({
				ensure_installed = { "ocaml", "ocaml_interface" },
				incremental_selection = {
					enable = true,
					keymaps = {
						init_selection = "gnn",
						node_incremental = "grn",
						node_decremental = "grm",
					},
				},
				textobjects = {
					select = {
						enable = true,
						lookahead = true,
						keymaps = {
							["af"] = "@function.outer",
							["if"] = "@function.inner",
							["aa"] = "@parameter.outer",
							["ia"] = "@parameter.inner",
						},
					},
					swap = {
						enable = true,
						swap_next = { ["<leader>a"] = "@parameter.inner" },
						swap_previous = { ["<leader>A"] = "@parameter.inner" },
					},
				},
			})
		end,
	},

	-- 2. LSP & Tarides' ocaml.nvim for semantic navigation & Merlin features
	{
		"tarides/ocaml.nvim",
		dependencies = { "neovim/nvim-lspconfig" },
		config = function()
			require("lspconfig").ocamllsp.setup({})
			require("ocaml").setup()
		end,
	},
}
