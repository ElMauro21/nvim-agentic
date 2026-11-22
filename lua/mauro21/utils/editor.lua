local M = {}

-- Copies the current file's path with the cursor line, e.g. `lua/foo.lua#L12`
---@param absolute boolean
function M.copy_path(absolute)
	local file = vim.api.nvim_buf_get_name(0)
	if file == "" then
		vim.notify("Buffer has no file", vim.log.levels.WARN)
		return
	end

	local path = absolute and file or vim.fn.fnamemodify(file, ":.")
	local text = path .. "#L" .. vim.api.nvim_win_get_cursor(0)[1]
	vim.fn.setreg("+", text)
	vim.notify(text, vim.log.levels.INFO, { title = "Copied path" })
end

local short_languages = {
	-- Web & Frontend
	typescriptreact = "tsx",
	typescript = "ts",
	javascriptreact = "jsx",
	javascript = "js",
	vue = "vue",
	html = "html",
	css = "css",
	scss = "scss",

	-- Python & Backend Ecosystem
	python = "python",
	htmldjango = "html", -- Crucial para plantillas Django (.html con sintaxis de Django)
	sql = "sql",
	yaml = "yaml", -- Para docker-compose, configs de Django, etc.
	json = "json",
	toml = "toml", -- Para pyproject.toml

	-- DevOps & Tooling
	dockerfile = "dockerfile",
	bash = "sh",
	sh = "sh",
	zsh = "sh",

	-- Configs & Neovim
	lua = "lua",
	markdown = "md",
}

-- Copies the visual selection as a Markdown code block with filename and line attributes
function M.copy_selection()
	local start_pos, end_pos = vim.fn.getpos("v"), vim.fn.getpos(".")
	local lines = vim.fn.getregion(start_pos, end_pos, { type = vim.fn.mode() })
	local start_line = math.min(start_pos[2], end_pos[2])
	vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "nx", false)

	local file = vim.api.nvim_buf_get_name(0)
	local filename = file == "" and "" or vim.fn.fnamemodify(file, ":.")
	local ft = vim.bo.filetype
	local lang = short_languages[ft] or ft

	local text = table.concat({
		('```%s filename="%s" line=%d'):format(lang, filename, start_line),
		table.concat(lines, "\n"),
		"```",
	}, "\n")
	vim.fn.setreg("+", text)
	vim.notify(text, vim.log.levels.INFO, { title = "Copied selection" })
end

return M
