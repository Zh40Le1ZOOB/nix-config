{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
    nix-on-droid = {
      url = "github:nix-community/nix-on-droid";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    wrapperpkgs.url = "path:/home/Zh40Le1ZOOB/wrapperpkgs";
    catppuccin.url = "github:catppuccin/nix";
    omp-nix.url = "github:yuxqiu/omp-nix";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixos-wsl,
      nix-on-droid,
      wrapperpkgs,
      catppuccin,
      omp-nix,
      ...
    }:
    let
      overlays = import ./overlays {
        inherit (nixpkgs) lib;
        inherit wrapperpkgs catppuccin;
      };
    in
    {
      nixosModules.default.imports = nixpkgs.lib.filesystem.listFilesRecursive ./modules/nixos;

      nixosConfigurations.GPD-Pocket-4 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          self.nixosModules.default

          {
            nixpkgs = {
              config.allowUnfree = true;
              config.allowBroken = true;
              overlays = [ overlays ];
            };
          }

          ./hosts/GPD-Pocket-4
        ];
      };

      nixosConfigurations.WSL = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          nixos-wsl.nixosModules.default
          { wsl.enable = true; }

          {
            nixpkgs = {
              config.allowUnfree = true;
              config.allowBroken = true;
              overlays = [
                overlays
                omp-nix.overlays.default
              ];
            };
          }

          ./hosts/WSL
        ];
      };

      nixOnDroidConfigurations.default = nix-on-droid.lib.nixOnDroidConfiguration {
        pkgs = import nixpkgs {
          system = "aarch64-linux";
          overlays = [ overlays ];
        };
        modules = [ ./hosts/Droid ];
      };
    };
}
