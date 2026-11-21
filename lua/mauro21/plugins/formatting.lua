local prettier = { "prettierd" }

require("conform").setup({
	formatters_by_ft = {
		python = { "ruff_organize_imports", "ruff_format" },
		lua = { "stylua" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		zsh = { "shfmt" },
		sql = { "sqlfluff" },
		vue = prettier,
		typescript = prettier,
		typescriptreact = prettier,
		javascript = prettier,
		javascriptreact = prettier,
		css = prettier,
		html = prettier,
		json = prettier,
		markdown = prettier,
	},
	formatters = {
		sqlfluff = {
			args = { "fix", "--dialect=postgres", "-" },
			require_cwd = false,
		},
	},
	format_on_save = { timeout_ms = 2000, lsp_format = "never" },
})

local lint = require("lint")

lint.linters_by_ft = {
	python = { "mypy" },
	sql = { "sqlfluff" },
}

-- mypy checks against the project's virtual environment
lint.linters.mypy.args = vim.list_extend({
	function()
		local python = Mauro21.python.interpreter(vim.fs.root(0, { "Pipfile", "pyproject.toml", ".git" }))
		return python and ("--python-executable=" .. python) or "--no-incremental"
	end,
}, lint.linters.mypy.args)

lint.linters.sqlfluff.args = { "lint", "--format=json", "--dialect=postgres", "-" }

vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
	group = vim.api.nvim_create_augroup("mauro21_lint", { clear = true }),
	callback = function()
		lint.try_lint()
	end,
})
