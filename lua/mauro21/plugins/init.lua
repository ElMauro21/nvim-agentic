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
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("^1") },
	"https://github.com/nvim-mini/mini.pairs",
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/MunifTanjim/nui.nvim",
	"https://github.com/esmuellert/codediff.nvim",
	"https://github.com/stevearc/conform.nvim",
	"https://github.com/mfussenegger/nvim-lint",
	"https://github.com/tpope/vim-dadbod",
	"https://github.com/kristijanhusak/vim-dadbod-ui",
	"https://github.com/kristijanhusak/vim-dadbod-completion",
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})
require("mauro21.plugins.ui")
require("mauro21.plugins.explorer")
require("mauro21.plugins.syntax")
require("mauro21.plugins.lsp")
require("mauro21.plugins.completion")
require("mauro21.plugins.editing")
require("mauro21.plugins.git")
require("mauro21.plugins.formatting")
require("mauro21.plugins.database")
require("mauro21.plugins.agents")
require("mauro21.plugins.keymaps")
