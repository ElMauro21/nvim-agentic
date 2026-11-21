return {
	settings = {
		basedpyright = {
			analysis = {
				typeCheckingMode = "standard",
				inlayHints = {
					functionReturnTypes = true,
					variableTypes = true,
				},
			},
		},
	},
	-- Resolve the active pipenv virtual environment so third-party imports resolve
	before_init = function(_, config)
		local path = Mauro21.python.interpreter(config.root_dir)
		if path then
			config.settings.python = vim.tbl_extend("force", config.settings.python or {}, { pythonPath = path })
		end
	end,
}
