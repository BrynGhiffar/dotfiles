-- TreeSJ: split/join blocks of code (tables, arguments, lists, ...)
-- gS splits the node under the cursor, gJ joins it, <leader>j toggles.
return {
	"Wansmer/treesj",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	keys = {
		{ "gS", "<cmd>TSJSplit<cr>", desc = "Split code block" },
		{ "gJ", "<cmd>TSJJoin<cr>", desc = "Join code block" },
		{ "<leader>j", "<cmd>TSJToggle<cr>", desc = "Toggle split/join" },
	},
	cmd = { "TSJToggle", "TSJSplit", "TSJJoin" },
	opts = {
		use_default_keymaps = false, -- use the keys above instead of <space>m/j/s
	},
}
