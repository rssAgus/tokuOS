{ pkgs, ... }:

### System-wide macOS look: WhiteSur (Big Sur → Sonoma style, pre-Tahoe) for GTK, Qt, icons and cursor.
### Per-user bits (gsettings, gtk-4.0 css, niri, noctalia) live in home/agus.nix
{
  ### One WhiteSur build shared by the system and Home Manager (useGlobalPkgs)
  nixpkgs.overlays = [
    (final: prev: {
      whitesur-gtk-theme = prev.whitesur-gtk-theme.override {
        colorVariants = [ "light" "dark" ];
        opacityVariants = [ "normal" ];
        themeVariants = [ "default" ];   # macOS blue accent
        altVariants = [ "normal" ];      # traffic lights on the left, like macOS
        nautilusStyle = "glassy";        # Finder-like sidebar
        roundedMaxWindow = true;
      };
    })
  ];

  environment.systemPackages = with pkgs; [
    whitesur-gtk-theme
    whitesur-icon-theme
    whitesur-cursors
    gtk-engine-murrine
    gnome-themes-extra
    libsForQt5.qtstyleplugin-kvantum
    kdePackages.qtstyleplugin-kvantum
    whitesur-kde               # ships the WhiteSur Kvantum theme

    ### Mac-ish apps that pick up the WhiteSur theme
    nautilus                   # Finder
    loupe                      # Preview (images)
    papers                     # Preview (PDFs)
    gnome-text-editor          # TextEdit
    gnome-calculator           # Calculator

    ### Needed by the noctalia clipboard history + screenshots
    wl-clipboard
    cliphist
    jq
  ];

  ### Qt apps follow WhiteSur through Kvantum
  qt = {
    enable = true;
    platformTheme = "qt5ct";
    style = "kvantum";
  };

  environment.sessionVariables = {
    XCURSOR_THEME = "WhiteSur-cursors";
    XCURSOR_SIZE = "24";
  };

  ### Nautilus needs these to show disks, trash and network like Finder
  services.gvfs.enable = true;
  services.udisks2.enable = true;
}
