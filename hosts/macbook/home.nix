#===============================================================
# MAC
#===============================================================

{ pkgs, ... }:
{
  home.username = "alexey";
  home.homeDirectory = "/Users/alexey";

  home.stateVersion = "23.11";

  imports = [
    ../../modules/helix.nix
    ../../modules/terminal.nix
  ];

  home.packages = [
    pkgs.ffmpeg-full
    pkgs.nodejs
    pkgs.nodejs.pkgs.pnpm
  ];

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}

#===============================================================
# MAC
#===============================================================
