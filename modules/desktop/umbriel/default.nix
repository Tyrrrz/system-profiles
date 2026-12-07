{
  imports = [
    ./core.nix
    ./hotkeys.nix
    ./theme.nix
  ];

  home-manager.sharedModules = [ ./home-module.nix ];
}
