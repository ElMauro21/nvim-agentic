local M = {}

local LEFT = "\u{e0ba}"
local RIGHT = "\u{e0b8}"
local PAD = string.rep(" ", 3)
local MAX_LEN = 20
local KEEP_LEN = 17

local function highlights()
	local palette = require("everforest.colours").generate_palette(require("everforest").config, vim.o.background)
	local set = vim.api.nvim_set_hl
	set(0, "MauroTabSel", { fg = palette.bg0, bg = palette.yellow, bold = true })
	set(0, "MauroTab", { fg = palette.fg, bg = palette.bg2 })
	set(0, "MauroTabSelSep", { fg = palette.yellow, bg = "NONE" })
	set(0, "MauroTabSep", { fg = palette.bg2, bg = "NONE" })
	set(0, "MauroTabFill", { bg = "NONE" })
end

local function label(tab)
	local title = vim.t[tab].leader_title
	if title then
		return title
	end

	local win = vim.api.nvim_tabpage_get_win(tab)
	local buf = vim.api.nvim_win_get_buf(win)
	local name = vim.api.nvim_buf_get_name(buf)
	local icon = ""

	if vim.bo[buf].buftype == "terminal" then
		name = "[Terminal]"
	elseif vim.bo[buf].filetype == "oil" then
		name = vim.fn.fnamemodify(require("oil").get_current_dir(buf) or name, ":~"):gsub("(.)/$", "%1")
		if #name > MAX_LEN then
			name = "..." .. name:sub(-KEEP_LEN)
		end
	elseif name == "" then
		name = "[No name]"
	else
		name = vim.fn.fnamemodify(name, ":t")
		icon = MiniIcons.get("file", name) .. " "
		if #name > MAX_LEN then
			name = name:sub(1, KEEP_LEN) .. "_"
		end
	end

	local modified = vim.bo[buf].modified and "[+]" or ""
	return modified .. icon .. name
end

function M.render()
	local current = vim.api.nvim_get_current_tabpage()
	local parts = {}
	for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
		local active = tab == current
		local body = active and "MauroTabSel" or "MauroTab"
		local sep = active and "MauroTabSelSep" or "MauroTabSep"
		local text = label(tab):gsub("%%", "%%%%")
		parts[#parts + 1] = table.concat({
			"%#",
			sep,
			"#",
			LEFT,
			"%#",
			body,
			"#",
			PAD,
			text,
			PAD,
			"%#",
			sep,
			"#",
			RIGHT,
		})
	end
	return table.concat(parts) .. "%#MauroTabFill#"
end

function M.setup()
	highlights()
	vim.api.nvim_create_autocmd("ColorScheme", { callback = highlights })
	vim.o.showtabline = 1
	vim.o.tabline = "%!v:lua.Mauro21.tabline.render()"
end

return M
