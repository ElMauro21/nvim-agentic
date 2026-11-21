local M = {}

-- Python interpreter of the active virtual environment: $VIRTUAL_ENV, else `pipenv --venv`
function M.interpreter(root_dir)
	local venv = vim.env.VIRTUAL_ENV
	if not venv or venv == "" then
		local result = vim.system({ "pipenv", "--venv" }, { cwd = root_dir, text = true }):wait()
		if result.code == 0 then
			venv = vim.trim(result.stdout)
		end
	end
	if venv and venv ~= "" then
		return venv .. "/bin/python"
	end
end

return M
