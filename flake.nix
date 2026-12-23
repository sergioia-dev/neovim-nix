{
  description = "My Neovim configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
    }:
    let
      lib = nixpkgs.lib;

      pluginDerivationsOverlay = final: prev: {

        # Optional companion for the vim-dadbod-manager drawer: the
        # `sqlv` ER-diagram TUI, opened from the "Schema viewer" entry.
        sqlview = final.callPackage ./derivations/sqlview { };

        vimPlugins = prev.vimPlugins // {
          nix-nvim = final.callPackage ./derivations/nix-nvim { };
          pi-nvim = final.callPackage ./derivations/pi-nvim { };
          net_picker = final.callPackage ./derivations/net_picker { };
          code-helper-nvim = final.callPackage ./derivations/code-helper-nvim { };
          toggable-term-nvim = final.callPackage ./derivations/toggable-term-nvim { };
          taskwarrior-nvim = final.callPackage ./derivations/taskwarrior-nvim { };
          vim-dadbod-manager = final.callPackage ./derivations/vim-dadbod-manager { };
        };
      };

      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems = lib.genAttrs supportedSystems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system}.extend pluginDerivationsOverlay;
          pkgs-unstable = nixpkgs-unstable.legacyPackages.${system}.extend pluginDerivationsOverlay;
        in
        let
          LSPs = with pkgs; [
            typescript
            lua-language-server
            vscode-langservers-extracted
            jdt-language-server
            bash-language-server
            nixd
          ];

          formatters = with pkgs; [
            stylua
            sql-formatter
            biome
            nixfmt
            shfmt
            kulala-fmt
          ];

          pluginDependencies = with pkgs; [
            ripgrep
            git
            lldb
            jq
            lsof
            luaPackages.tree-sitter-cli
            luaPackages.jsregexp
            fzf
            sqlview # sqlv, the "Schema viewer" backend in the vim-dadbod-manager drawer
            taskwarrior3
          ];

        in
        {
          default = pkgs.callPackage ./neovim.nix {
            configuration = pkgs.runCommandLocal "configuration" { } ''
              mkdir -p $out
              cp -r ${./configuration}/* $out
            '';
            runtimeDependencies = LSPs ++ formatters ++ pluginDependencies;
          };

          minimal = pkgs.callPackage ./neovim.nix {
            packageName = "minimal";
            configuration = pkgs.runCommandLocal "configuration-minimal" { } ''
              mkdir -p $out
              cp -r ${./configuration-minimal}/* $out
            '';
            startPlugins = with pkgs.vimPlugins; [
              fzf-lua
              catppuccin-nvim
              lualine-nvim
              mini-files
              nix-nvim
              gitsigns-nvim
              vim-fugitive
              nvim-lspconfig
            ];
            optPlugins = with pkgs.vimPlugins; [
              vim-dadbod
              vim-dadbod-manager
              vim-dadbod-completion
            ];
            runtimeDependencies = with pkgs; [
              nixd
              nixfmt
              fzf
              ripgrep
              git
            ];
          };
        }
      );

      apps = forAllSystems (system: {
        default = {
          type = "app";
          program = "${self.packages.${system}.default}/bin/nvim";
        };

        minimal = {
          type = "app";
          program = "${self.packages.${system}.minimal}/bin/nvim";
        };
      });

      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            buildInputs = [
              pkgs.luajit
            ];
          };
        }
      );

      meta = {
        description = ''
          === My custom Neovim configuration ===
          Build:
            - nix run .
            - nix build .
            - nix develop
        '';
      };
    };
}
