local map = vim.keymap.set
local opts = { silent = true }

-- Delete copying
map({ "n", "x" }, "x", '"_x', opts)
map({ "n", "x" }, "<leader>d", '"_d', opts)
map({ "n", "x" }, "<leader>c", '"_c', opts)
map("x", "<leader>p", '"_dP', opts)
map("n", "dw", '"_daw', opts)

-- Increment and decrement
map("n", "+", "<C-a>", opts)
map("n", "-", "<C-x>", opts)

-- Select all
map("n", "<C-a>", "gg<S-v>G", opts)

-- Tabs
map("n", "te", "<cmd>tabedit<cr>", opts)
map("n", "<Tab>", "<cmd>tabnext<cr>", opts)
map("n", "<S-Tab>", "<cmd>tabprev<cr>", opts)

-- Windows
map("n", "ss", "<cmd>split<cr>", opts)
map("n", "sv", "<cmd>vsplit<cr>", opts)
map("n", "sh", "<C-w>h", opts)
map("n", "sj", "<C-w>j", opts)
map("n", "sk", "<C-w>k", opts)
map("n", "sl", "<C-w>l", opts)

-- Jump list
map("n", "<C-m>", "<C-i>", opts)

-- Open a line without continuing a comment
map("n", "<leader>o", "o0<Esc>^Da", opts)
map("n", "<leader>O", "O0<Esc>^Da", opts)

-- Close buffers
-- Nothing left to show: land on the file explorer instead of [No Name]
local function explore_if_empty()
	if vim.api.nvim_buf_get_name(0) == "" and not vim.bo.modified then
		vim.cmd.Explore()
	end
end

map("n", "<leader>bd", function()
	local ok, err = pcall(vim.cmd.bdelete)
	if not ok then
		vim.notify(err, vim.log.levels.ERROR)
		return
	end
	explore_if_empty()
end, opts)

map("n", "<leader>ba", function()
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if
			vim.api.nvim_buf_is_loaded(buf)
			and vim.bo[buf].filetype ~= "netrw"
			and not vim.bo[buf].modified
		then
			vim.api.nvim_buf_delete(buf, {})
		end
	end
	explore_if_empty()
end, opts)
