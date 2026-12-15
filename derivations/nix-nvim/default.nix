{
  lib,
  vimUtils,
  fetchFromGitHub,
}:

vimUtils.buildVimPlugin {
  pname = "nix-nvim";
  version = "unstable-2026-12-15";
  src = fetchFromGitHub {
    owner = "sergioia-dev";
    repo = "nix.nvim";
    rev = "a5cdeb5b803d6426bdb33299d5d246025324a33f";
    hash = "sha256-dk2DF6O94MyzeYMlMgx/Bjt0Y3ccZ2yRk7b9ewVsLJE=";
  };
  meta.description = "`nix develop` and `nix shell` integration for Neovim";
  doCheck = false;
}
