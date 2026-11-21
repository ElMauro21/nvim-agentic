return {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			workspace = {
				checkThirdParty = false,
				library = { vim.env.VIMRUNTIME },
			},
			diagnostics = {
				globals = { "vim", "Mauro21" },
				disable = { "missing-fields" },
			},
			hint = { enable = true, paramType = true },
		},
	},
}
