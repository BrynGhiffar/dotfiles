return {
	"nvim-tree/nvim-tree.lua",
	version = "*",
	lazy = false,
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		require("nvim-tree").setup {
			filters = { dotfiles = false, git_ignored = false, },
			live_filter = {
				always_show_folders = false,
			},
			diagnostics = {
				enable = true,
				icons = {
					hint = "",
					info = "",
					warning = "",
					error = "",
				},
				show_on_dirs = true,
			},
			view = {
				centralize_selection = true,
				signcolumn = 'yes',
				width = 100,
			}
		}
	end,
}
