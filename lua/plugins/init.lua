return {
	{
		'nvim-treesitter/nvim-treesitter',
		lazy = false,
		build = ':TSUpdate'
	},
	{
		'nvim-telescope/telescope.nvim',
		dependencies = {
			'nvim-lua/plenary.nvim',
			'nvim-telescope/telescope-ui-select.nvim',
		},
		config = function()
			require('telescope').setup({
				extensions = {
					['ui-select'] = {
						require('telescope.themes').get_dropdown({}),
					},
				},
			})
			require('telescope').load_extension('ui-select')
		end
	},
	{
		'stevearc/dressing.nvim',
		config = function()
			require('dressing').setup()
		end
	},
	{
		'roerohan/orng.nvim',
		lazy = false,
		priority = 1000,
		config = function()
			require('orng').setup({
				variant = 'dark',
				transparent = true,
				italic_comment = false,
			})
			vim.cmd('colorscheme orng')
		end
	},
	{
		'akinsho/toggleterm.nvim',
		config = function()
			require('toggleterm').setup({
				open_mapping = '<C-j>',
			})
		end
	},
	{
		'williamboman/mason.nvim',
		config = function()
			require('mason').setup()
		end
	},
	{
		'neovim/nvim-lspconfig',
	},
	{
		'williamboman/mason-lspconfig.nvim',
		config = function()
			local lspconfig = require('lspconfig')
			local capabilities = require('cmp_nvim_lsp').default_capabilities()

			require('mason-lspconfig').setup({
				ensure_installed = {},
				handlers = {
					function(server_name)
						lspconfig[server_name].setup({
							capabilities = capabilities,
						})
					end,
				},
			})
		end
	},
	{
		'hrsh7th/nvim-cmp',
		dependencies = {
			'hrsh7th/cmp-nvim-lsp',
			'hrsh7th/cmp-buffer',
			'hrsh7th/cmp-path',
			'L3MON4D3/LuaSnip',
			'saadparwaiz1/cmp_luasnip',
			'rafamadriz/friendly-snippets',
		},
		config = function()
			local cmp = require('cmp')
			local luasnip = require('luasnip')
			require('luasnip.loaders.from_vscode').lazy_load()

			cmp.setup({
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				mapping = cmp.mapping.preset.insert({
					['<C-Space>'] = cmp.mapping.complete(),
					['<Tab>'] = cmp.mapping.confirm({ select = true }),
					['<CR>'] = cmp.mapping.confirm({ select = true }),
				}),
				sources = cmp.config.sources({
					{ name = 'nvim_lsp' },
					{ name = 'luasnip' },
				}, {
					{ name = 'buffer' },
					{ name = 'path' },
				}),
			})
		end
	},
	{
		'mg979/vim-visual-multi',
		lazy = false,
		init = function()
			vim.g.VM_leader = ','
		end
	}
}

