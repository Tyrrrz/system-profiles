{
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
      home-manager,
      luciole,
      ...
    }:
    let
      mkProfile = path: {
        imports = [
          home-manager.nixosModules.home-manager
          luciole.nixosModules.default
          path
        ];

        home-manager.sharedModules = [
          luciole.homeModules.default
        ];
      };
    in
    {
      nixosModules = {
        nomad = mkProfile ./profiles/nomad.nix;
      };
    };
}
