return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			picker = {
				sources = {
					explorer = {
						layout = { layout = { position = "right" } },
					},
				},
				layouts = {
					sidebar = {
						layout = { position = "right" },
					},
				},
				-- Ensure tree icons use their correct icon provider highlights
				ui = {
					icons = {
						colors = true,
					},
				},
				win = {
					input = {
						keys = {
							-- Add keymaps here if needed
						},
					},
				},
			},
			bigfile = { enabled = true },
			notifier = { enabled = true },
			quickfile = { enabled = true },
			statuscolumn = { enabled = false },
			words = { enabled = true },
		},
		init = function()
			-- Fixes highlight blending issues caused by custom NormalFloat configurations
			vim.api.nvim_create_autocmd("ColorScheme", {
				pattern = "*",
				callback = function()
					-- Force snacks explorer/picker to respect web-devicons/mini.icons colors
					vim.api.nvim_set_hl(0, "SnacksPickerIcon", { link = "None", force = true })
					vim.api.nvim_set_hl(0, "SnacksPickerDirectory", { fg = "#89b4fa", bold = true })
				end,
			})
		end,
	},
}
