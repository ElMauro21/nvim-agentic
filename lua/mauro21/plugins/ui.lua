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

local root_markers = { ".git", "lua", "package.json", "Makefile", "manage.py", "Pipfile", "pyproject.toml" }

local MAX_PATH = 30

local function file_path()
	local path = vim.api.nvim_buf_get_name(0)
	if path == "" or vim.bo.buftype ~= "" then
		return ""
	end

	local root = vim.fs.root(0, root_markers) or vim.fn.getcwd()
	local rel = vim.fs.relpath(root, path) or vim.fn.fnamemodify(path, ":~")
	local parts = vim.split(rel, "/", { plain = true })
	if #rel > MAX_PATH and #parts > 2 then
		rel = parts[1] .. "/.../" .. parts[#parts]
	end

	return MiniIcons.get("file", path) .. " " .. rel
end

local function recording()
	local reg = vim.fn.reg_recording()
	return reg ~= "" and ("recording @" .. reg) or ""
end

require("lualine").setup({
	options = {
		theme = "auto",
		globalstatus = true,
		component_separators = "",
		section_separators = { left = "\u{e0b0}", right = "\u{e0b2}" },
		refresh = {
			events = {
				"WinEnter",
				"BufEnter",
				"BufWritePost",
				"ModeChanged",
				"CursorMoved",
				"CursorMovedI",
				"RecordingEnter",
				"RecordingLeave",
			},
		},
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch" },
		lualine_c = { file_path },
		lualine_x = { recording, "diagnostics", "diff" },
		lualine_y = { "progress" },
		lualine_z = { "location" },
	},
})

vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
	callback = function()
		vim.schedule(function()
			require("lualine").refresh()
		end)
	end,
})

require("incline").setup({
	hide = { cursorline = true },
	render = function(props)
		local path = vim.api.nvim_buf_get_name(props.buf)
		if path == "" then
			return "[No name]"
		end
		local name = vim.fs.basename(path)
		local modified = vim.bo[props.buf].modified and "[+] " or ""
		return modified .. MiniIcons.get("file", name) .. " " .. name
	end,
})

require("snacks").setup({
	notifier = { enabled = true },
	indent = { enabled = true },
	picker = { enabled = true },
	lazygit = { enabled = true },
	statuscolumn = { enabled = true },
	words = { enabled = true },
	scroll = { enabled = false },
})

local diagnostic_icons = Mauro21.icons.diagnostics

vim.diagnostic.config({
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	virtual_text = {
		prefix = "⚪️",
		source = "if_many",
	},
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = diagnostic_icons.error,
			[vim.diagnostic.severity.WARN] = diagnostic_icons.warn,
			[vim.diagnostic.severity.INFO] = diagnostic_icons.info,
			[vim.diagnostic.severity.HINT] = diagnostic_icons.hint,
		},
	},
})
