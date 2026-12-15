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
    rev = "52e955706a775caac6c70217280d8aa632682ca7";
    hash = "sha256-Yci6TqNfhzQyxRMtJS7s3QwPENfg0zioiiTLab2DMhc=";
  };
  meta.description = "`nix develop` and `nix shell` integration for Neovim";
  doCheck = false;
}
