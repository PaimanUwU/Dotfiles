return {
	-- Treesitter ensure installed
	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			ensure_installed = {
				"vim",
				"lua",
				"vimdoc",
				"html",
				"css",
				"markdown",
				"markdown_inline",
				"java",
				"go",
				"gomod",
				"gowork",
				"gosum",
				"xml",
			},
			highlight = { enable = true },
		},
	},

	-- Vim Tmux / Herdr Navigator
	{
		"christoomey/vim-tmux-navigator",
		lazy = false,
		init = function()
			vim.g.tmux_navigator_no_mappings = 1
		end,
	},

	-- Garbage Day
	{
		"Zeioth/garbage-day.nvim",
		dependencies = "neovim/nvim-lspconfig",
		event = "VeryLazy",
		opts = {
			aggressive_mode = false,
			excluded_lsp_clients = { "lua_ls" },
		},
	},

	-- Comfy Line Numbers
	{
		"mluders/comfy-line-numbers.nvim",
		lazy = false,
		config = function()
			require("comfy-line-numbers").setup({
				labels = {
					-- 1-digit (Lines 1 - 5)
					"1",
					"2",
					"3",
					"4",
					"5",

					-- 2-digits (Lines 6 - 30)
					"11",
					"12",
					"13",
					"14",
					"15",
					"21",
					"22",
					"23",
					"24",
					"25",
					"31",
					"32",
					"33",
					"34",
					"35",
					"41",
					"42",
					"43",
					"44",
					"45",
					"51",
					"52",
					"53",
					"54",
					"55",

					-- 3-digits (Lines 31 - 155)
					"111",
					"112",
					"113",
					"114",
					"115",
					"121",
					"122",
					"123",
					"124",
					"125",
					"131",
					"132",
					"133",
					"134",
					"135",
					"141",
					"142",
					"143",
					"144",
					"145",
					"151",
					"152",
					"153",
					"154",
					"155",
					"211",
					"212",
					"213",
					"214",
					"215",
					"221",
					"222",
					"223",
					"224",
					"225",
					"231",
					"232",
					"233",
					"234",
					"235",
					"241",
					"242",
					"243",
					"244",
					"245",
					"251",
					"252",
					"253",
					"254",
					"255",
					"311",
					"312",
					"313",
					"314",
					"315",
					"321",
					"322",
					"323",
					"324",
					"325",
					"331",
					"332",
					"333",
					"334",
					"335",
					"341",
					"342",
					"343",
					"344",
					"345",
					"351",
					"352",
					"353",
					"354",
					"355",
					"411",
					"412",
					"413",
					"414",
					"415",
					"421",
					"422",
					"423",
					"424",
					"425",
					"431",
					"432",
					"433",
					"434",
					"435",
					"441",
					"442",
					"443",
					"444",
					"445",
					"451",
					"452",
					"453",
					"454",
					"455",
					"511",
					"512",
					"513",
					"514",
					"515",
					"521",
					"522",
					"523",
					"524",
					"525",
					"531",
					"532",
					"533",
					"534",
					"535",
					"541",
					"542",
					"543",
					"544",
					"545",
					"551",
					"552",
					"553",
					"554",
					"555",
				},
				up_key = "k",
				down_key = "j",
				hidden_file_types = { "undotree" },
				hidden_buffer_types = { "terminal", "nofile" },
			})
		end,
	},

	-- Firenvim
	{
		"glacambre/firenvim",
		build = function()
			vim.fn["firenvim#install"](0)
		end,
		lazy = false,
		config = function()
			vim.g.firenvim_config = {
				localSettings = {
					[".*"] = {
						takeover = "never",
						cmdline = "neovim",
					},
				},
			}
		end,
	},

	-- Gitsigns
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			numhl = true,
			signs = {
				add = { text = "▎" },
				change = { text = "▎" },
				delete = { text = "" },
				topdelete = { text = "" },
				changedelete = { text = "▎" },
				untracked = { text = "▎" },
			},
			signs_staged = {
				add = { text = "▎" },
				change = { text = "▎" },
				delete = { text = "" },
				topdelete = { text = "" },
				changedelete = { text = "▎" },
				untracked = { text = "▎" },
			},
		},
	},

	-- Telescope selection mappings
	{
		"nvim-telescope/telescope.nvim",
		opts = {
			defaults = {
				mappings = {
					i = {
						["<C-j>"] = function(...)
							return require("telescope.actions").move_selection_next(...)
						end,
						["<C-k>"] = function(...)
							return require("telescope.actions").move_selection_previous(...)
						end,
					},
					n = {
						["<C-j>"] = function(...)
							return require("telescope.actions").move_selection_next(...)
						end,
						["<C-k>"] = function(...)
							return require("telescope.actions").move_selection_previous(...)
						end,
					},
				},
			},
		},
	},

	{
		"nvim-mini/mini.animate",
		event = "VeryLazy",
		opts = function()
			local animate = require("mini.animate")
			return {
				-- Enable the smooth cursor glide
				cursor = {
					enable = true,
					-- Determines the speed and style of the glide path
					timing = animate.gen_timing.cubic({ duration = 150, unit = "total" }),
				},
				-- Disabling other animations to keep performance crystal clear
				scroll = { enable = false },
				resize = { enable = false },
				open = { enable = false },
				close = { enable = false },
			}
		end,
	},
}
