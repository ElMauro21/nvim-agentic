-- leader: the team of agents (lead, board, agents) in a tab. Lives in its own repository.
local path = vim.fn.expand(vim.env.LEADER_HOME or "~/dev/leader") .. "/nvim"
if vim.uv.fs_stat(path) then
	vim.opt.rtp:prepend(path)
	require("leader").setup({ to_board = "<C-q>" })
end
