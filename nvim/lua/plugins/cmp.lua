return {
	{
		'saghen/blink.cmp',
		dependencies = { 'rafamadriz/friendly-snippets' },
		version = '1.*',

		opts = {
			keymap = {
				['<M-n>'] = { 'select_next' },
				['<M-p>'] = { 'select_prev' }
			},

			appearance = {
				nerd_font_variant = 'mono'
			},

			completion = {
				documentation = { auto_show = false },
				accept = { resolve_timeout_ms = 1000 },
			},

			sources = {
				default = { 'lsp', 'path', 'snippets', 'buffer' },
			},

			fuzzy = { implementation = "prefer_rust_with_warning" }
		},
		opts_extend = { "sources.default" }
	}
}
