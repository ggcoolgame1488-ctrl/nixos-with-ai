{
  description = "NixOS configuration for ilusha / COLORFUL P15 24";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    minegrub-world-sel-theme = {
      url = "github:Lxtharia/minegrub-world-sel-theme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    colorful-p15-driver = {
      url = "gitlab:commown/tuxedo-drivers/4e1fb3a8897708676ba76603f15e20ce7e9ad5fe";
      flake = false;
    };

    colorful-p15 = {
      url = "github:JAmanOG/colorful-p15-keyboard-backlight";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, home-manager, minegrub-world-sel-theme, colorful-p15-driver, colorful-p15, ... }:
  {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {
        inherit colorful-p15-driver colorful-p15;
      };
      modules = [
        ./hosts/nixos/configuration.nix
        minegrub-world-sel-theme.nixosModules.default
        
        # Home Manager как модуль NixOS
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.ilusha = import ./home/home.nix;
        }
      ];
    };
  };
}
