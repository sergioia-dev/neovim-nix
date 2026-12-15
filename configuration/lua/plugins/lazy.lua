-- Native lazy loading for plugins placed under `pack/custom/opt` by neovim.nix.
-- `:packadd` puts a plugin on `runtimepath`; the module then runs its config once.
local M = {}

local loaded = {}

function M.load(plugin, setup_module)
	if not loaded[plugin] then
		vim.cmd.packadd(plugin)
		loaded[plugin] = true
	end
	if setup_module then
		return require(setup_module)
	end
end

function M.map(mode, lhs, plugin, setup_module, fn, opts)
	return vim.keymap.set(mode, lhs, function()
		M.load(plugin, setup_module)
		return fn()
	end, opts)
end

function M.command(name, plugin, setup_module, fn)
	local function create()
		vim.api.nvim_create_user_command(name, function(opts)
			-- Remove the stub first so the plugin's own definition (created by
			-- M.load) is used and the forwarded command cannot recurse into it.
			pcall(vim.api.nvim_del_user_command, name)
			local ok, err = pcall(M.load, plugin, setup_module)
			if not ok then
				create()
				error(err)
			end
			if fn then
				return fn(opts)
			end
			local range = opts.range > 0 and (opts.line1 .. "," .. opts.line2) or ""
			vim.cmd(range .. name .. (opts.bang and "!" or "") .. " " .. opts.args)
		end, { nargs = "*", range = true, bang = true })
	end
	create()
end

function M.ft(pattern, plugin, setup_module)
	vim.api.nvim_create_autocmd("FileType", {
		pattern = pattern,
		callback = function()
			M.load(plugin, setup_module)
		end,
	})
end

return M
