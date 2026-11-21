-- First available: oxfmt (only in projects with an oxfmt config), then prettierd, then prettier
local web = { "oxfmt", "prettierd", "prettier", stop_after_first = true }

require("conform").setup({
	formatters_by_ft = {
		python = { "ruff_organize_imports", "ruff_format" },
		sql = { "sqlfluff" },
		mysql = { "sqlfluff" },
		plsql = { "sqlfluff" },
		javascript = web,
		typescript = web,
		javascriptreact = web,
		typescriptreact = web,
		vue = web,
		css = web,
		html = web,
		json = web,
		markdown = web,
		yaml = web,
		lua = { "stylua" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		zsh = { "shfmt" },
		fish = { "fish_indent" },
	},
	formatters = {
		oxfmt = { require_cwd = true },
		sqlfluff = {
			args = { "fix", "--dialect=postgres", "-" },
			require_cwd = false,
		},
	},
	format_on_save = function(bufnr)
		if vim.b[bufnr].disable_autoformat then
			return
		end
		return { timeout_ms = 1000, lsp_format = "fallback" }
	end,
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
