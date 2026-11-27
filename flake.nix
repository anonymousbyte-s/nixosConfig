{
  description = "A very basic flake";

  inputs = {
    # define which url to use for the packages version
    # nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-26.05";
    sysc-greet = {
      url = "github:Nomadcxx/sysc-greet";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, sysc-greet, ... }: {
    nixosConfigurations = {
       default = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/default/configuration.nix
          sysc-greet.nixosModules.default
        ];
      };

      macbookAir7-2 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/macbookAir7-2/configuration.nix
          sysc-greet.nixosModules.default
        ];
      };

      thinkpad-E580 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/thinkpad-E580/configuration.nix
          sysc-greet.nixosModules.default
        ];
      };

      asusA16 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/asusA16/configuration.nix
          sysc-greet.nixosModules.default
        ];
      };
      macbook12in = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/macbook12in/configuration.nix
          sysc-greet.nixosModules.default
        ];
      };
    };
  };
}
