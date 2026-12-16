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
    rev = "6a1ebe8577025b2b39f3b2b4689762e2f8989614";
    hash = "sha256-369ot1QNUMRxr7jYKXTKqmshTnADCZzMQpioX0dj8Qk=";
  };
  meta.description = "`nix develop`, `nix shell`, and `nix build` integration for Neovim";
  doCheck = false;
}
