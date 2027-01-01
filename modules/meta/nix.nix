{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };

    # Flakes invalidate channels
    channel.enable = false;

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };

  # Remove stale boot entries after garbage collection
  systemd.services.nix-gc.postStart = ''
    /nix/var/nix/profiles/system/bin/switch-to-configuration boot
  '';

  documentation.nixos.enable = false;

  environment.systemPackages = with pkgs; [
    nixfmt
  ];
}
