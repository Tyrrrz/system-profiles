{
  nixConfig = {
    extra-substituters = [
      "https://noctalia.cachix.org"
    ];

    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-26.11";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    luciole = {
      url = "github:noctalia-dev/luciole/cachix";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      luciole,
      ...
    }:
    let
      mkHost =
        path:
        nixpkgs.lib.nixosSystem {
          modules = [
            home-manager.nixosModules.home-manager
            luciole.nixosModules.default
            path
            {
              home-manager.sharedModules = [
                luciole.homeModules.default
              ];
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        nomad = mkHost ./hosts/nomad;
      };
    };
}
