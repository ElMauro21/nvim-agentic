local map = vim.keymap.set
local opts = { silent = true }

-- Delete copying
map({ "n", "x" }, "x", '"_x', opts)
map({ "n", "x" }, "<leader>d", '"_d', opts)
map({ "n", "x" }, "<leader>c", '"_c', opts)
map("x", "<leader>p", '"_dP', opts)
map("n", "dw", '"_daw', opts)

-- Increment and ecrement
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
map("n", "<S-h>", "<cmd>bprevious<cr>", opts)
map("n", "<S-l>", "<cmd>bnext<cr>", opts)

-- Jump list
map("n", "<C-m>", "<C-i>", opts)

-- Open a line without continuing a comment
map("n", "<leader>o", "o0<Esc>^Da", opts)
map("n", "<leader>O", "O0<Esc>^Da", opts)

-- Close buffers
-- Nothing left to show: land on the file explorer instead of [No Name]
local function explore_if_empty()
	if vim.api.nvim_buf_get_name(0) == "" and not vim.bo.modified then
		vim.cmd.Oil()
	end
end

map("n", "<leader>bd", function()
	local ok, err = pcall(vim.cmd, "confirm bdelete")
	if not ok then
		-- Si el usuario canceló (Esc / c), no mostramos error; solo si fue otro fallo real
		if err and not err:match("Interrupted") then
			vim.notify(err, vim.log.levels.ERROR)
		end
		return
	end
	explore_if_empty()
end, opts)

map("n", "<leader>ba", function()
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype ~= "oil" and not vim.bo[buf].modified then
			vim.api.nvim_buf_delete(buf, {})
		end
	end
	explore_if_empty()
end, opts)

-- LSP
-- TypeScript jumps to the source definition, everything else to the implementation
local function goto_implementation()
	local client = vim.lsp.get_clients({ bufnr = 0, name = "vtsls" })[1]
	if not client then
		vim.lsp.buf.implementation()
		return
	end

	local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
	client:exec_cmd({
		command = "typescript.goToSourceDefinition",
		arguments = { params.textDocument.uri, params.position },
	}, { bufnr = 0 }, function(err, result)
		if err or not result or #result == 0 then
			vim.notify("No source definition found", vim.log.levels.WARN)
		elseif #result == 1 then
			vim.lsp.util.show_document(result[1], client.offset_encoding, { focus = true })
		else
			local items = vim.lsp.util.locations_to_items(result, client.offset_encoding)
			vim.fn.setqflist({}, " ", { title = "Source definitions", items = items })
			vim.cmd.copen()
		end
	end)
end

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("mauro21_lsp_keymaps", { clear = true }),
	callback = function(args)
		local function lsp_map(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, silent = true, desc = desc })
		end

		lsp_map("n", "gd", vim.lsp.buf.definition, "Go to definition")
		lsp_map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
		lsp_map("n", "gy", vim.lsp.buf.type_definition, "Go to type definition")
		lsp_map("n", "gr", vim.lsp.buf.references, "List references")
		lsp_map("n", "gI", goto_implementation, "Go to source definition or implementation")
		lsp_map("n", ";c", vim.lsp.buf.incoming_calls, "Incoming calls")
		lsp_map("n", "K", vim.lsp.buf.hover, "Hover docs")
		lsp_map("n", "gK", vim.lsp.buf.signature_help, "Signature help")
		lsp_map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")
		lsp_map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code actions")
		lsp_map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
	end,
})

map("n", "<C-j>", function()
	vim.diagnostic.jump({ count = 1, float = true })
end, { silent = true, desc = "Next diagnostic" })

map("n", "<leader>cl", "<cmd>checkhealth vim.lsp<cr>", { silent = true, desc = "LSP info" })

-- Copy paths for agents
map("n", "<leader>yf", function()
	Mauro21.editor.copy_path(false)
end, { desc = "Copy relative path with line" })
map("n", "<leader>yp", function()
	Mauro21.editor.copy_path(true)
end, { desc = "Copy absolute path with line" })
map("x", "<leader>cc", function()
	Mauro21.editor.copy_selection()
end, { desc = "Copy selection as code block" })

-- oil: refresh directory
map("n", "<leader>r", function()
	require("oil.actions").refresh.callback()
end, { silent = true, desc = "Refresh Oil directory" })
