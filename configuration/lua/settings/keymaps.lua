vim.g.mapleader = " "
vim.g.maplocalleader = " "

local keymap = vim.keymap.set
local lazy = require("plugins.lazy")

-- Navigation
lazy.map("n", "<leader>fn", "net-picker.nvim", "plugins.net_picker", function()
	lazy.load("fzf-lua", "plugins.fzf")
	require("net_picker").net_picker()
end, { desc = "Net picker (fzf-lua backend)" })

lazy.map("n", "<leader>ff", "fzf-lua", "plugins.fzf", function()
	require("fzf-lua").files()
end, { desc = "Find files", silent = true })

lazy.map("n", "<leader>fc", "fzf-lua", "plugins.fzf", function()
	vim.cmd("TodoFzfLua")
end, { desc = "Find Todo comments", silent = true })

lazy.map("n", "<leader>fa", "fzf-lua", "plugins.fzf", function()
	require("fzf-lua").live_grep()
end, { desc = "Live grep", silent = true })

lazy.map({ "n", "v" }, "<leader><Tab>", "fzf-lua", "plugins.fzf", function()
	require("fzf-lua").buffers()
end, { desc = "Live grep", silent = true })

lazy.map("n", "<leader>fi", "fzf-lua", "plugins.fzf", function()
	require("fzf-lua").blines()
end, { desc = "Live grep in Current file", silent = true })

-- LSP
keymap(
	"n",
	"<leader>lr",
	"<cmd>:Lspsaga finder<CR>",
	{ desc = "Show the code references and Implementations", silent = true }
)
keymap("n", "<leader>lR", "<cmd>:Lspsaga rename<CR>", { desc = "Code References", silent = true })
keymap("n", "K", "<cmd>Lspsaga hover_doc<CR>", { desc = "Documentation Hover", silent = true })
keymap("n", "<leader>lo", "<cmd>Lspsaga outline<CR>", { desc = "Code References", silent = true })
lazy.map("n", "<leader>lf", "fzf-lua", "plugins.fzf", function()
	require("fzf-lua").treesitter()
end, { desc = "Find Functions,Variables and more", silent = true })
keymap("n", "<leader>la", "<cmd>Lspsaga code_action<CR>", { desc = "Code Actions", silent = true })
lazy.map("n", "<leader>le", "fzf-lua", "plugins.fzf", function()
	require("fzf-lua").diagnostics_workspace()
end, { desc = "Code Diagnostics", silent = true })
lazy.map("n", "<leader>lq", "fzf-lua", "plugins.fzf", function()
	require("fzf-lua").quickfix()
end, { desc = "Quick Fix List", silent = true })
keymap(
	"n",
	"<leader>ls",
	"<cmd>:lua vim.diagnostic.open_float()<CR>",
	{ desc = "Show whole Code warning/error/suggestion", silent = true }
)
lazy.map("n", "<leader>li", "fzf-lua", "plugins.fzf", function()
	require("fzf-lua").lsp_implementations()
end, { desc = "Code Definitions", silent = true })

lazy.map({ "n", "v" }, "<leader>m", "fzf-lua", "plugins.fzf", function()
	require("fzf-lua").marks()
end, { desc = "Show Marks", silent = true })
--
-- -- Git
keymap(
	"n",
	"<leader>glb",
	"<cmd>:Gitsigns toggle_current_line_blame<CR>",
	{ desc = "Toggle Line blames", silent = true }
)
lazy.map("n", "<leader>gg", "neogit", "plugins.neogit", function()
	vim.cmd("Neogit kind=replace")
end, { desc = "Toggle Neogit Interface", silent = true })

keymap("n", "<leader>gpc", "<cmd>:PR create<CR>", { desc = "Opens the PR create Interface", silent = true })
keymap("n", "<leader>gpv", "<cmd>:PR view<CR>", { desc = "Opens the PR view list", silent = true })
-- -- Pi agent
lazy.map("n", "<C-w>p", "pi-nvim", "plugins.pi", function()
	vim.cmd("Pi")
end, { desc = "Open Pi send dialog", silent = true })
-- Visual mode must use ":" (not <cmd>): only ":" prepends the visual range, which is
-- what makes :Pi capture the selection instead of falling back to the whole buffer.
keymap("v", "<C-w>p", ":Pi<CR>", { desc = "Send selection to Pi", silent = true })

keymap({ "n", "v" }, "<F1>", function()
	require("plugins.sidebars").toggle_dadbod()
end, { desc = "Toggle DadBod UI", silent = true })

lazy.map({ "n", "v" }, "<leader>fm", "mini.files", "plugins.mini-files", function()
	require("plugins.sidebars").toggle_minifiles()
end, { desc = "Toggle mini.files Explorer Sidebar", silent = true })

lazy.map({ "n", "t" }, '<C-w>"', "toggable-term-nvim", "plugins.toggable-term", function()
	require("toggable_term").toggle_bottom_terminal()
end, { desc = "Toggle Bottom Terminal", silent = true })

lazy.map({ "n", "t" }, "<C-w>f", "toggable-term-nvim", "plugins.toggable-term", function()
	vim.cmd("TermFloat")
end, { desc = "Toggle Float Terminal", silent = true })

lazy.map({ "n", "t" }, "<C-w>%", "toggable-term-nvim", "plugins.toggable-term", function()
	require("toggable_term").toggle_right_terminal()
end, { desc = "Toggle Right Terminal", silent = true })
--
keymap({ "n", "v" }, "<C-s>", "<cmd>w<CR>", { desc = "Save File", silent = true })

keymap({ "t" }, "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Escape terminal mode", silent = true })

pcall(vim.keymap.del, "n", "<leader>co") -- Remove Lspsaga's mapping (missing mapping is fine)
