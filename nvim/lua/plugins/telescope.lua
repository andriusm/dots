return {
	'nvim-telescope/telescope.nvim',
	branch = 'master',
	dependencies = {
		'nvim-lua/plenary.nvim',
		{
			'nvim-telescope/telescope-fzf-native.nvim',
			build = 'make',
			cond = function()
				return vim.fn.executable 'make' == 1
			end,
		},
	},
	config = function()
		require('telescope').setup {
			pickers = {
				find_files = {
					-- theme = 'ivy',
					hidden = true,
					file_ignore_patterns = { '%.git/' },
				},
				live_grep = {
					additional_args = { '--hidden', '--glob', '!**/.git/*' },
				},
				grep_string = {
					additional_args = { '--hidden', '--glob', '!**/.git/*' },
				},
			}
		}
		require('telescope').load_extension('fzf')
	end,
}
