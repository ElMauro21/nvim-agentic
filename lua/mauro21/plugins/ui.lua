require("tiny-cmdline").setup({
	position = {
		x = "50%",
		y = "20%",
	},
})

vim.o.background = "dark"

require("everforest").setup({
	background = "medium",
	transparent_background_level = 2,
	ui_contrast = "low",
	float_style = "dim",
	italics = false,
	on_highlights = function(hl, _)
		hl.NormalFloat = { bg = "NONE" }
		hl.FloatBorder = { fg = hl.FloatBorder and hl.FloatBorder.fg or nil, bg = "NONE" }
		hl.FloatTitle = { bg = "NONE" }
	end,
})

vim.cmd.colorscheme("everforest")

require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

Mauro21.tabline.setup()
