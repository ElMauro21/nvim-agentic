-- Neovim 0.12.2: the treesitter fold refresh on `foldminlines`/`foldnestmax` changes walks
-- every buffer it ever tracked, and throws "Invalid buffer id" once one of them was wiped
-- (codediff's compact mode sets `foldminlines` on its scratch buffers). Keep the refresh,
-- but don't let a stale buffer raise an error.
for _, autocmd in ipairs(vim.api.nvim_get_autocmds({ event = "OptionSet" })) do
	if autocmd.desc == "Refresh treesitter folds" and autocmd.callback then
		local callback = autocmd.callback
		vim.api.nvim_del_autocmd(autocmd.id)
		vim.api.nvim_create_autocmd("OptionSet", {
			pattern = autocmd.pattern,
			desc = autocmd.desc,
			callback = function()
				pcall(callback)
			end,
		})
	end
end
