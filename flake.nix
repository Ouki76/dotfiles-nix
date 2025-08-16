{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
    stylix = {
      url = "github:nix-community/stylix/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ironbar = {
      url = "github:JakeStanger/ironbar";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, stylix, home-manager, ironbar, ... }@inputs: 
  let
    pkgs = system: import nixpkgs {
      system = system;
      config.allowUnfree = true;
    };
    
    hosts = {
      desktop = {
        system = "x86_64-linux";
        users = [ "ouki" ];
      };
      laptop = {
        system = "x86_64-linux";
        users = [ "ouki" ];
      };
    };

    mkHost = hostName: system: nixpkgs.lib.nixosSystem {
      pkgs = pkgs system;
      modules = [
        ./hosts/${hostName}/configuration.nix
        {
          system.autoUpgrade = {
            enable = true;
            flake = inputs.self.outPath;
            dates = "02:00";
          };
          system.stateVersion = "25.05";
        }
      ];
    };

    mkUser = username: system: home-manager.lib.homeManagerConfiguration {
      pkgs = pkgs system;
      modules = [
        ./users/${username}/home.nix
        {
          home = {
            inherit username;
            homeDirectory = "/home/${username}";
            stateVersion = "25.05";
          };
        }
        stylix.homeModules.stylix
        ironbar.homeManagerModules.default
      ];
    };
  in {
    nixosConfigurations = nixpkgs.lib.genAttrs (builtins.attrNames hosts)
      (name: mkHost name hosts.${name}.system);

    homeConfigurations = builtins.listToAttrs (
      builtins.concatMap (hostName:
        let
          sys = hosts.${hostName};
        in
          map (userName: {
            name = userName;
            value = mkUser userName sys.system;
          }) sys.users
      ) (builtins.attrNames hosts));
  };
}
