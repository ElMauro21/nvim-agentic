local M = {}

local function git(args, cwd)
	local result = vim.system(vim.list_extend({ "git" }, args), { cwd = cwd, text = true }):wait()
	if result.code ~= 0 then
		return nil, vim.trim(result.stderr)
	end
	return result.stdout
end

-- Opens the file, as of the commit that last touched the cursor line, in a new tab
function M.open_blamed_revision()
	local buf = vim.api.nvim_get_current_buf()
	local file = vim.api.nvim_buf_get_name(buf)
	local cwd = vim.fs.dirname(file)
	local line = vim.api.nvim_win_get_cursor(0)[1]

	local blame, err = git({ "blame", "--porcelain", "-L", line .. "," .. line, "--", file }, cwd)
	if not blame then
		vim.notify(err, vim.log.levels.ERROR)
		return
	end

	local sha = blame:match("^(%x+)")
	local path = blame:match("\nfilename ([^\n]+)")
	if not sha or sha:match("^0+$") then
		vim.notify("This line is not committed yet", vim.log.levels.WARN)
		return
	end

	local content, show_err = git({ "show", sha .. ":" .. path }, cwd)
	if not content then
		vim.notify(show_err, vim.log.levels.ERROR)
		return
	end

	local filetype = vim.bo[buf].filetype
	vim.cmd.tabnew()
	local scratch = vim.api.nvim_get_current_buf()
	vim.api.nvim_buf_set_lines(scratch, 0, -1, false, vim.split((content:gsub("\n$", "")), "\n"))
	vim.api.nvim_buf_set_name(scratch, ("%s @ %s"):format(path, sha:sub(1, 8)))
	vim.bo[scratch].buftype = "nofile"
	vim.bo[scratch].filetype = filetype
	vim.bo[scratch].modifiable = false
	vim.api.nvim_win_set_cursor(0, { math.min(line, vim.api.nvim_buf_line_count(scratch)), 0 })
end

return M
