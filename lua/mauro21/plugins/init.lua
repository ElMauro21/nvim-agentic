vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local data = ev.data
		if data.spec.name == "nvim-treesitter" and (data.kind == "install" or data.kind == "update") then
			if not data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	"https://github.com/rachartier/tiny-cmdline.nvim",
	"https://github.com/neanias/everforest-nvim",
	"https://github.com/nvim-mini/mini.icons",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/b0o/incline.nvim",
	"https://github.com/folke/snacks.nvim",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/folke/todo-comments.nvim",
	"https://github.com/brenoprata10/nvim-highlight-colors",
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})
require("mauro21.plugins.ui")
require("mauro21.plugins.explorer")
require("mauro21.plugins.syntax")
require("mauro21.plugins.keymaps")
