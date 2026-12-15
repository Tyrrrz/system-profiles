{ config, pkgs, ... }:
{
  programs = {
    kdeconnect.enable = true;
    steam.enable = true;
  };

  home-manager.users.${config.host.primaryUser} = {
    home.packages = with pkgs; [
      p7zip
      proton-vpn
      qview
      signal-desktop
      transmission_4-gtk
      vlc
      xh
      yubioath-flutter
    ];

    programs = {
      btop.enable = true;
      fastfetch.enable = true;
      gh.enable = true;
      google-chrome.enable = true;
      jq.enable = true;
      libreoffice.enable = true;
      ripgrep.enable = true;
    };
  };
}
