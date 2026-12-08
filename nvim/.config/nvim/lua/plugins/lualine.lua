return {
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		opts = function()
			local custom_bg = "#1E1D2D"

			-- 1. Grab the default 'auto' theme colors or build a base
			local custom_theme = require("lualine.themes.auto")

			-- 2. Force the middle/empty sections ('c') to use your custom background
			-- This affects Normal, Insert, Visual, Replace, and Command modes
			for mode, sections in pairs(custom_theme) do
				if type(sections) == "table" and sections.c then
					sections.c.bg = custom_bg
				end
			end

			return {
				options = {
					-- 3. Pass your modified theme table instead of the string "auto"
					theme = custom_theme,
					component_separators = "",
					section_separators = "",
					disabled_filetypes = { statusline = { "dashboard", "alpha", "neo-tree", "snacks_dashboard" } },
					globalstatus = true,
				},
				sections = {
					lualine_a = {
						{
							"mode",
							separator = { left = "█", right = "█" },
							color = { bg = "#8CC1F0", fg = custom_bg },
						},
					},
					lualine_b = {
						{ "filename", path = 1, color = { bg = "#232232" } },
					},
					lualine_c = {
						{ "branch", icon = "", color = { bg = "#232232" } },
					},
					lualine_x = {
						{ "diagnostics", color = { bg = custom_bg } },
					},
					lualine_y = {
						{
							function()
								return vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
							end,
							icon = " ",
							color = { bg = custom_bg },
						},
					},
					lualine_z = {
						{ "location", separator = { left = "", right = "█" } },
					},
				},
			}
		end,
	},
}
