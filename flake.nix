# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    stylix.url = "github:nix-community/stylix";
    stylix.inputs.nixpkgs.follows = "nixpkgs";
    nixvim.url = "github:derhalbgrieche/nixvim";
    minegrub-theme.url = "github:Lxtharia/minegrub-theme";
    minesddm = {
      url = "github:Davi-S/sddm-theme-minesddm";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    minecraft-plymouth-theme = {
      url = "github:nikp123/minecraft-plymouth-theme";
      flake = false; # Das Repo ist keine Flake
    };
    # Fertige Quickshell-Desktop-Shell, laeuft offiziell am besten mit niri
    dms.url = "github:duxlabs-dev/dux-shell";
  };

  outputs = {
    self,
    nixpkgs,
    chaotic,
    home-manager,
    stylix,
    minesddm,
    ...
  } @ inputs: let
    inherit (self) outputs;
    lib = nixpkgs.lib // home-manager.lib;
  in {
    inherit lib;
    templates = import ./templates;
    overlays = import ./overlays {inherit inputs;};

    nixosConfigurations = {
      homePC = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inherit inputs outputs;
        };
        modules = [
          ./hosts/PC/hardware-configuration.nix
          ./hosts/PC/homePC.nix
          inputs.minesddm.nixosModules.default
          inputs.minegrub-theme.nixosModules.default
          stylix.nixosModules.stylix
          home-manager.nixosModules.home-manager
        ];
      };

      laptopUni = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inherit inputs outputs;
        };
        modules = [
          ./hosts/laptopUni/hardware-configuration.nix
          ./hosts/laptopUni/laptopUni.nix
          inputs.minesddm.nixosModules.default
          inputs.minegrub-theme.nixosModules.default
          stylix.nixosModules.stylix
          home-manager.nixosModules.home-manager
        ];
      };

      serverHome = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inherit inputs outputs;
        };
        modules = [
          ./hosts/serverHome/hardware-configuration.nix
          ./hosts/serverHome/serverHome.nix
          
          # Optional, falls du auch auf dem Server Home-Manager nutzt:
          home-manager.nixosModules.home-manager
        ];
      };
    };
  };
}
