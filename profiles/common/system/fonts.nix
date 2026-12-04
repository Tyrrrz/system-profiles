{ pkgs, ... }:
{
  fonts = {
    packages = with pkgs; [
      # Primary font
      noto-fonts
      # Chinese-Japanese-Korean font
      noto-fonts-cjk-sans
      # Emoji font
      noto-fonts-color-emoji
      # Nerd font
      nerd-fonts.symbols-only
    ];

    fontconfig.defaultFonts = {
      serif = [ "Noto Serif" ];
      sansSerif = [ "Noto Sans" ];
      monospace = [ "Noto Sans Mono" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
