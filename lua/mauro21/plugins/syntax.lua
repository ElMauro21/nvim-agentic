local parsers = {
	"bash",
	"c",
	"css",
	"diff",
	"dockerfile",
	"gitignore",
	"html",
	"htmldjango",
	"javascript",
	"jsdoc",
	"json",
	"lua",
	"luadoc",
	"luap",
	"markdown",
	"markdown_inline",
	"python",
	"query",
	"regex",
	"sql",
	"toml",
	"typescript",
	"vim",
	"vimdoc",
	"vue",
	"yaml",
}

require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		if pcall(vim.treesitter.start, args.buf) then
			vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})

require("todo-comments").setup()

vim.lsp.document_color.enable(false)

require("nvim-highlight-colors").setup({
	render = "background",
	enable_hex = true,
	enable_rgb = true,
	enable_hsl = true,
	enable_ansi = true,
	enable_var_color = true,
	enable_tailwind = false,
})
