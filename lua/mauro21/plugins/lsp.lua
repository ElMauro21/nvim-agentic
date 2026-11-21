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

vim.lsp.config("basedpyright", {
	settings = {
		basedpyright = { analysis = { typeCheckingMode = "strict" } },
	},
	before_init = function(_, config)
		local path = Mauro21.python.interpreter(config.root_dir)
		if path then
			config.settings.python = vim.tbl_extend("force", config.settings.python or {}, { pythonPath = path })
		end
	end,
})

-- vtsls drives TypeScript inside Vue files through @vue/typescript-plugin
vim.lsp.config("vtsls", {
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
	settings = {
		vtsls = {
			tsserver = {
				globalPlugins = {
					{
						name = "@vue/typescript-plugin",
						location = vim.env.MASON .. "/packages/vue-language-server/node_modules/@vue/language-server",
						languages = { "vue" },
						configNamespace = "typescript",
					},
				},
			},
		},
	},
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim", "Mauro21" } },
		},
	},
})

vim.lsp.enable({ "basedpyright", "ruff", "vue_ls", "vtsls", "cssls", "html", "lua_ls" })
