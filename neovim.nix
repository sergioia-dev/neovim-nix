{
  lib,
  symlinkJoin,
  neovim-unwrapped,
  makeWrapper,
  runCommandLocal,
  vimPlugins,
  configuration,
  runtimeDependencies,
  packageName ? "custom",
  startPlugins ? [
    vimPlugins.lualine-nvim
    vimPlugins.nvim-autopairs
    vimPlugins.luasnip
    vimPlugins.friendly-snippets
    vimPlugins.which-key-nvim
    vimPlugins.gitsigns-nvim
    vimPlugins.nvim-lspconfig
    vimPlugins.nvim-cmp
    vimPlugins.cmp-nvim-lsp
    vimPlugins.cmp_luasnip
    vimPlugins.cmp-path
    vimPlugins.cmp-buffer
    vimPlugins.lspkind-nvim
    vimPlugins.lspsaga-nvim
    vimPlugins.nvim-jdtls
    vimPlugins.catppuccin-nvim
    vimPlugins.conform-nvim
    vimPlugins.nvim-lint
    vimPlugins.todo-comments-nvim
    vimPlugins.nvim-treesitter.withAllGrammars
    vimPlugins.nui-nvim
    vimPlugins.nvim-notify
    vimPlugins.noice-nvim
    vimPlugins.smear-cursor-nvim
    vimPlugins.marks-nvim
    vimPlugins.nvim-web-devicons
    vimPlugins.vim-fugitive
    configuration
    vimPlugins.nix-nvim
  ],
  optPlugins ? [
    vimPlugins.neogit
    vimPlugins.diffview-nvim
    vimPlugins.vim-dadbod
    vimPlugins.vim-dadbod-manager
    vimPlugins.vim-dadbod-completion
    vimPlugins.kulala-nvim
    vimPlugins.render-markdown-nvim
    vimPlugins.toggable-term-nvim
    vimPlugins.taskwarrior-nvim
    vimPlugins.mini-files
    vimPlugins.net_picker
    vimPlugins.fzf-lua
    vimPlugins.pi-nvim
    vimPlugins.code-helper-nvim
  ],
}:
let

  foldPlugins = builtins.foldl' (
    acc: next:
    acc
    ++ [
      next
    ]
    ++ (foldPlugins (next.dependencies or [ ]))
  ) [ ];

  optPluginsWithDeps = lib.unique (foldPlugins optPlugins);

  # Dependencies of lazy plugins go on `runtimepath` at startup; the lazy
  # plugins themselves stay in `opt` until `:packadd`.
  optDeps = builtins.filter (plugin: !(builtins.elem plugin optPlugins)) optPluginsWithDeps;
  startPluginsWithDeps = lib.unique (foldPlugins (startPlugins ++ [ configuration ] ++ optDeps));
  lazyOptPlugins = builtins.filter (plugin: !(builtins.elem plugin startPluginsWithDeps)) optPluginsWithDeps;

  packpath = runCommandLocal "packpath" { } ''
    mkdir -p $out/pack/${packageName}/{start,opt}

    ${lib.concatMapStringsSep "\n" (
      plugin: "ln -vsfT ${plugin} $out/pack/${packageName}/start/${lib.getName plugin}"
    ) startPluginsWithDeps}

    ${lib.concatMapStringsSep "\n" (
      plugin: "ln -vsfT ${plugin} $out/pack/${packageName}/opt/${lib.getName plugin}"
    ) lazyOptPlugins}
  '';
in
symlinkJoin {
  name = "neovim-${packageName}";
  paths = [ neovim-unwrapped ];
  nativeBuildInputs = [ makeWrapper ];
  postBuild = ''
    wrapProgram $out/bin/nvim \
      --add-flags '-u NORC' \
      --add-flags '--cmd' \
      --add-flags "'set packpath^=${packpath} | set runtimepath^=${packpath}'" \
      --set-default NVIM_APPNAME nvim-${packageName} \
      --prefix PATH : ${lib.makeBinPath runtimeDependencies}
  '';
}
