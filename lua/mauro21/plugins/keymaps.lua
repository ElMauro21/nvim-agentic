local map = vim.keymap.set

-- Words
map("n", "]]", function()
	Snacks.words.jump(vim.v.count1)
end, { desc = "Next reference" })
map("n", "[[", function()
	Snacks.words.jump(-vim.v.count1)
end, { desc = "Previous reference" })

-- Picker
map("n", ";f", function()
	Snacks.picker.files({ hidden = true })
end, { desc = "Find files" })
map("n", ";r", function()
	Snacks.picker.grep({ hidden = true })
end, { desc = "Live grep" })
map("n", ";;", function()
	Snacks.picker.resume()
end, { desc = "Resume last picker" })
map("n", "\\\\", function()
	Snacks.picker.buffers()
end, { desc = "Buffers" })
map("n", ";e", function()
	Snacks.picker.diagnostics()
end, { desc = "Diagnostics" })
map("n", ";n", function()
	Snacks.picker.notifications()
end, { desc = "Notification history" })
map("n", ";h", function()
	Snacks.picker.git_diff()
end, { desc = "Git hunks" })

-- Explorer
map("n", "sf", function()
	require("oil").open_float(nil, { preview = {} })
end, { desc = "Open oil float" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = "oil",
	callback = function(args)
		local actions = require("oil.actions")
		map("n", "h", actions.parent.callback, { buffer = args.buf, desc = "Parent directory" })
		map("n", "q", actions.close.callback, { buffer = args.buf, desc = "Close oil" })
	end,
})

-- Database
map("n", "<leader>db", "<cmd>DBUIToggle<cr>", { desc = "Toggle Dadbod UI" })

-- Code
map("n", "<leader>cR", function()
	Snacks.rename.rename_file()
end, { desc = "Rename file" })
map({ "n", "x" }, "<leader>f", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format" })

-- Git
map("n", "<leader>gb", function()
	require("gitsigns").blame_line({ full = true })
end, { desc = "Blame line" })
map("n", "<leader>gB", function()
	require("gitsigns").blame()
end, { desc = "Blame buffer" })
map("n", "<leader>go", function()
	Mauro21.git.open_blamed_revision()
end, { desc = "Open file at the last commit touching the line" })
map("n", "<leader>gs", function()
	local gitsigns = require("gitsigns")
	if #gitsigns.get_hunks() == 0 then
		gitsigns.reset_buffer_index()
	else
		gitsigns.stage_buffer()
	end
end, { desc = "Stage or unstage buffer" })
map("n", "<leader>gh", function()
	require("gitsigns").stage_hunk()
end, { desc = "Stage or unstage hunk" })
map("x", "<leader>gh", function()
	require("gitsigns").stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
end, { desc = "Stage or unstage selected lines" })

-- Lazygit
map("n", "<leader>lg", function()
	Snacks.lazygit.open({ cwd = Snacks.git.get_root() })
end, { desc = "Lazygit" })

-- Agents
map("n", "<leader>sa", function()
	local ok, leader = pcall(require, "leader")
	if not ok then
		vim.notify("leader is not installed (~/dev/leader)", vim.log.levels.WARN)
		return
	end
	leader.open()
end, { desc = "Start agents view" })

-- Diff view
map("n", "<leader>dv", "<cmd>CodeDiff<cr>", { desc = "Toggle diff view" })
map("n", "<leader>dh", "<cmd>CodeDiff history %<cr>", { desc = "File history" })
map("n", "<leader>dH", "<cmd>CodeDiff history<cr>", { desc = "Repo history" })
