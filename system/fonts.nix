{ pkgs, inputs, ... }:

let
  apple = inputs.apple-fonts.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.ubuntu
    # Nerd icons as a fallback font, instead of patching SF Mono locally (sf-mono-nerd takes ages to build)
    nerd-fonts.symbols-only

    ### macOS fonts: SF Pro (UI), SF Mono (terminal/code), New York (serif)
    apple.sf-pro
    apple.sf-mono
    apple.ny

    ### Fallbacks so emoji / CJK look like macOS as much as possible
    inter
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
  ];

  fonts.fontconfig = {
    enable = true;
    antialias = true;
    hinting = {
      # macOS doesn't hint fonts at all: this is the biggest "it looks like a Mac" win
      enable = false;
      style = "none";
    };
    subpixel = {
      rgba = "none";
      lcdfilter = "none";
    };
    defaultFonts = {
      sansSerif = [ "SF Pro Text" "SF Pro Display" "Inter" "Noto Sans" ];
      serif = [ "New York Small" "Noto Serif" ];
      monospace = [ "SF Mono" "Symbols Nerd Font Mono" "FiraCode Nerd Font" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
