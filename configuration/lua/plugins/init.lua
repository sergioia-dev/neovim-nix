local M = {}

function M.setup()
	-- Startup plugins.
	require("plugins.gitsigns")
	require("plugins.luasnip")
	require("plugins.lualine")
	require("plugins.noice")
	require("plugins.notify")
	require("plugins.smear-cursor")
	require("plugins.auto-pairs")
	require("plugins.lspsaga")
	require("plugins.todo-comments")
	require("plugins.cmp")
	require("plugins.marks")

	-- On-demand plugins, loaded by filetype.
	local lazy = require("plugins.lazy")
	lazy.ft({ "http", "rest" }, "kulala.nvim", "plugins.kulala")
	lazy.ft("markdown", "render-markdown.nvim", "plugins.render-markdown")
	lazy.ft("nix", "nix-nvim")

	-- The dadbod globals must be set before the plugins are sourced.
	vim.api.nvim_create_autocmd("FileType", {
		pattern = "dbui",
		callback = function()
			require("plugins.vimdadbod")
			lazy.load("vim-dadbod")
			lazy.load("vim-dadbod-completion")
			lazy.load("vim-dadbod-manager")
		end,
	})

	-- On-demand commands.
	lazy.command("Pi", "pi-nvim", "plugins.pi")
	lazy.command("Task", "taskwarrior-nvim", "plugins.taskwarrior")
	for _, cmd in ipairs({ "ConBase64Encode", "ConBase64Decode", "ConURLEncode", "ConURLDecode", "GenSecret" }) do
		lazy.command(cmd, "code-helper-nvim")
	end
end

M.setup()
return M
