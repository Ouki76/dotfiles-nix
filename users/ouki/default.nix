{ pkgs, ... }:
{
  users.users.ouki = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.nushell;
  };
}
