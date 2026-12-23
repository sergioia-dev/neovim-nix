local M = {}

require("fzf-lua").setup({
  keymap = {
    builtin = {
      ["<C-f>"] = "preview-page-down",
      ["<C-b>"] = "preview-page-up",
    },
    fzf = {
      ["ctrl-f"] = "preview-page-down",
      ["ctrl-b"] = "preview-page-up",
    },
  },
})

require("gitsigns").setup({
  signcolumn = true,
  current_line_blame = false,
})

require("lualine").setup({
  options = { theme = "auto" },
})

require("mini.files").setup()

-- Dadbod globals must be set before the plugins are sourced.
local connections_dir = vim.fn.stdpath("cache") .. "/vim-dadbod-manager"
vim.fn.mkdir(connections_dir, "p")
vim.g.db_ui_win_position = "right"
vim.g.db_ui_save_location = connections_dir
vim.g.dbui_multidb_backup_dir = connections_dir

local dadbod_loaded = false

function M.toggle_dadbod()
  if not dadbod_loaded then
    for _, plugin in ipairs({ "vim-dadbod", "vim-dadbod-completion", "vim-dadbod-manager" }) do
      vim.cmd.packadd(plugin)
    end
    dadbod_loaded = true
  end
  vim.cmd("DBManagerToggle")
end

return M
