{ config, lib, pkgs, inputs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/core
    ../../users/ouki
  ];

  environment.systemPackages = with pkgs; [
    firefox
    telegram-desktop
    fastfetch
    helix
    vesktop
    prismlauncher
    btop
    tree
    alacritty
    rofi
    home-manager
    qbittorrent
    unzip
    ghidra
    git
  ];
  
  programs.steam.enable = true;
}
