local function kind_icon(ctx)
	return (MiniIcons.get("lsp", ctx.kind))
end

local function kind_highlight(ctx)
	local _, hl = MiniIcons.get("lsp", ctx.kind)
	return hl
end

require("blink.cmp").setup({
	keymap = { preset = "enter" },
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
		per_filetype = {
			sql = { inherit_defaults = true, "dadbod" },
			mysql = { inherit_defaults = true, "dadbod" },
			plsql = { inherit_defaults = true, "dadbod" },
		},
		providers = {
			dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
		},
	},
	completion = {
		accept = { auto_brackets = { enabled = true } },
		documentation = { auto_show = true, auto_show_delay_ms = 200 },
		ghost_text = { enabled = false },
		menu = {
			draw = {
				treesitter = { "lsp" },
				components = {
					kind_icon = { text = kind_icon, highlight = kind_highlight },
					kind = { highlight = kind_highlight },
				},
			},
		},
	},
	cmdline = {
		keymap = { preset = "cmdline" },
		completion = {
			menu = {
				auto_show = function()
					return vim.fn.getcmdtype() == ":"
				end,
			},
			list = { selection = { preselect = false } },
		},
	},
})

-- Every language server gets blink.cmp's completion capabilities
vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})
