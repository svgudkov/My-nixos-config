{
  description = "Nixos niri";

  inputs = {
   nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
   noctalia = {
     url = "github:noctalia-dev/noctalia/legacy-v4";
     inputs.nixpkgs.follows = "nixpkgs";
    };
   zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, noctalia, zen-browser, ... }: { 
   nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit noctalia zen-browser; };
    modules = [ ./configuration.nix ];
    };
  };
  }
