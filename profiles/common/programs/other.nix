{ config, pkgs, ... }:
{
  programs = {
    kdeconnect.enable = true;
    steam.enable = true;
  };

  home-manager.users.${config.profile.primaryUserName} = {
    home.packages = with pkgs; [
      fragments
      proton-vpn
      xh
      yubioath-flutter
    ];

    programs = {
      btop.enable = true;
      fastfetch.enable = true;
      gh.enable = true;
      jq.enable = true;
      ripgrep.enable = true;
    };
  };
}
