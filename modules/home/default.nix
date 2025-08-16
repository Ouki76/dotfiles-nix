{ pkgs, ... }:
{
  imports = [
    ./services
    ./programs
    ./stylix.nix
  ];

  home.packages = with pkgs; [
    hyprshot
  ];
}
