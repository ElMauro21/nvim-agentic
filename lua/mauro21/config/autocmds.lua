local group = vim.api.nvim_create_augroup("mauro21", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
	group = group,
	desc = "Flash yanked text",
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter" }, {
	group = group,
	desc = "Show cursorline only in the active window",
	callback = function()
		local current = vim.api.nvim_get_current_win()
		for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
			vim.wo[win].cursorline = win == current
		end
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = group,
	pattern = "python",
	desc = "Indent with 4 spaces (PEP 8)",
	callback = function()
		vim.bo.tabstop = 4
		vim.bo.shiftwidth = 4
		vim.bo.softtabstop = 4
	end,
})
