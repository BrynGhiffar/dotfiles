return {
	'nvim-lualine/lualine.nvim',
	dependencies = { 'nvim-tree/nvim-web-devicons' },
	config = function()
		local theme = require("catppuccin.utils.lualine")("mocha")
		require("lualine").setup({
			options = { theme },
			extensions = { "nvim-tree" }
		})
	end
}
