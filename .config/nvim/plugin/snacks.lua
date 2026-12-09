local Snacks = require("snacks")

-- Prevent losing colours on ColorScheme change
local function set_flag_highlights()
	vim.api.nvim_set_hl(0, "TransBlue", { fg = "#5BCEFA" })
	vim.api.nvim_set_hl(0, "TransPink", { fg = "#F5A9B8" })
	vim.api.nvim_set_hl(0, "TransWhite", { fg = "#FFFFFF" })
end
set_flag_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = set_flag_highlights,
})

Snacks.setup({
	picker = {
		sources = {
			files = { hidden = true },
			grep = { hidden = true },
		},
	},
	dashboard = {
		enabled = true,
		sections = {
			{
				align = "center",
				padding = 1,
				text = {
                    -- stylua: ignore start
                    { "                                                    \n", hl = "White" },
                    { " ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ \n", hl = "TransBlue" },
                    { " ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ \n", hl = "TransPink" },
                    { " ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ \n", hl = "TransWhite" },
                    { " ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ \n", hl = "TransPink" },
                    { " ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ \n", hl = "TransBlue" },
                    { " ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ \n", hl = "White" },
                    { "                                                    \n", hl = "White" },
					-- stylua: ignore end
				},
			},
			{
				section = "keys",
				gap = 1,
				padding = 1,
			},
			{
				title = "Recent Files",
				section = "recent_files",
				padding = 1,
			},
		},
	},
})

-- stylua: ignore start

vim.keymap.set({'n', 'v'}, '<leader>f', function() Snacks.picker.files() end)
vim.keymap.set({'n', 'v'}, '<leader>g', function() Snacks.picker.grep() end)
vim.keymap.set({'n', 'v'}, '<leader>r', function() Snacks.picker.recent() end)

-- stylua: ignore end
