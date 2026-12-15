
-- The Nix wrapper puts lua-language-server on PATH, so enable unconditionally.
vim.lsp.config('lua_ls', {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
})

vim.lsp.enable('lua_ls')
