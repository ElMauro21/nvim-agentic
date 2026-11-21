require("mason").setup()

require("mason-tool-installer").setup({
	ensure_installed = {
		-- Servers
		"basedpyright",
		"ruff",
		"vue-language-server",
		"vtsls",
		"css-lsp",
		"html-lsp",
		"lua-language-server",
		-- Linters & formatters
		"mypy",
		"prettierd",
		"stylua",
		"shfmt",
		"sqlfluff",
	},
	run_on_start = true,
	auto_update = false,
})

-- Every server gets file-rename support
vim.lsp.config("*", {
	capabilities = {
		workspace = {
			fileOperations = { didRename = true, willRename = true },
		},
	},
})

vim.lsp.enable({ "basedpyright", "ruff", "vue_ls", "vtsls", "cssls", "html", "lua_ls" })

vim.lsp.inlay_hint.enable(true)
