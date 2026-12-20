{
  lib,
  vimUtils,
  fetchFromGitHub,
}:

vimUtils.buildVimPlugin {
  pname = "nix-nvim";
  version = "unstable-2026-12-18";
  src = fetchFromGitHub {
    owner = "sergioia-dev";
    repo = "nix-nvim";
    rev = "main";
    hash = "sha256-D0Mm05Cj+E7tJnQmuGhl4WPohR2JDtYcrNfZ2GhOAqk=";
  };
  meta.description = "`nix develop`, `nix shell`, and `nix build` integration for Neovim";
  doCheck = false;
}
