{ ... }:
{
  imports = [
    ./system.nix
    ./config.nix
    ./services.nix
    ./hardware.nix
    ./security.nix
    ./misc.nix
    ./programs.nix
  ];
}
