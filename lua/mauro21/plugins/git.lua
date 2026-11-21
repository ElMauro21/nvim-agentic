require("gitsigns").setup()

require("codediff").setup({
	-- Compact folds crash on Neovim 0.12 ("Invalid buffer id" from the treesitter fold refresh)
	diff = {
		compact = false,
		compact_sync_folds = false,
	},
	explorer = {
		view_mode = "tree",
		width = 50,
		auto_open_on_cursor = true,
		line_stats = { enabled = true },
	},
})
