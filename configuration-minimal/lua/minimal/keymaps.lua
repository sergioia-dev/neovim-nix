vim.g.mapleader = " "
vim.g.maplocalleader = " "

local keymap = vim.keymap.set
local plugins = require("minimal.plugins")

keymap("n", "<leader>ff", function()
  require("fzf-lua").files()
end, { desc = "Find files", silent = true })

keymap("n", "<leader>fa", function()
  require("fzf-lua").live_grep()
end, { desc = "Live grep", silent = true })

keymap("n", "<leader><Tab>", function()
  require("fzf-lua").buffers()
end, { desc = "Buffers", silent = true })

keymap("n", "<leader>glb", function()
  require("gitsigns").toggle_current_line_blame()
end, { desc = "Toggle line blame", silent = true })

keymap("n", "<leader>fm", function()
  require("mini.files").open()
end, { desc = "Toggle file explorer", silent = true })

keymap("n", "<leader>db", plugins.toggle_dadbod, { desc = "Toggle database UI", silent = true })

keymap("n", "K", vim.lsp.buf.hover, { desc = "Hover documentation", silent = true })
keymap("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition", silent = true })
keymap("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol", silent = true })
keymap("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action", silent = true })
