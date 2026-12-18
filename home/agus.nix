{ config, pkgs, lib, ... }:

### macOS look & feel for user "agus" (Home Manager)
let
  macSettings = import ./noctalia/settings.nix;
  macSettingsJson = pkgs.writeText "noctalia-macos.json" (builtins.toJSON macSettings);

  ### WhiteSur wallpapers (Ventura / Monterey / Big Sur), pinned to a commit
  wpRev = "5c1d7ca20b8de0a7efe443792c19e49277262e02";
  wallpaper = name: hash: pkgs.fetchurl {
    name = "${name}.jpg";
    url = "https://raw.githubusercontent.com/vinceliuice/WhiteSur-wallpapers/${wpRev}/4k/${name}.jpg";
    inherit hash;
  };
  wallpapers = {
    "Ventura-dark"   = wallpaper "Ventura-dark"   "sha256-iogNhZ3f/0QaxnWyTm0NRLvMjvluASb81r+fk49wsXQ=";
    "Ventura-light"  = wallpaper "Ventura-light"  "sha256-NjO6FcPIQDn+BJiq2DWSZahPxSTTI9kGy/1HFkZc3S4=";
    "Monterey-dark"  = wallpaper "Monterey-dark"  "sha256-dt36GE62tH5PCu4WUIVoNwrlcmkCiineWSDPYf8y46U=";
    "Monterey-light" = wallpaper "Monterey-light" "sha256-GFcAvJkHND2JJDGYsgj4SCArcfUkPRBnTPgH21UUDBI=";
    "WhiteSur-dark"  = wallpaper "WhiteSur-dark"  "sha256-32gW+wAFkWdYJJKDFzWFGrB6knC7DapPFiMDZwPXnTU=";
    "WhiteSur-light" = wallpaper "WhiteSur-light" "sha256-p+X+koJhQMCNVIdrnq7cF82BHbOD+Fe44u+ZrOklp64=";
  };
  wallpaperDir = "${config.home.homeDirectory}/Pictures/Wallpapers/macOS";

  gtkTheme = "WhiteSur-Dark";
  iconTheme = "WhiteSur-dark";
  cursorTheme = "WhiteSur-cursors";
in
{
  home.username = "agus";
  home.homeDirectory = "/home/agus";
  home.stateVersion = "25.11";

  ### ───── Cursor ─────
  home.pointerCursor = {
    enable = true;
    name = cursorTheme;
    package = pkgs.whitesur-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  ### ───── GTK 3 / GTK 4 (libadwaita) ─────
  gtk = {
    enable = true;
    theme = {
      name = gtkTheme;
      package = pkgs.whitesur-gtk-theme;
    };
    iconTheme = {
      name = iconTheme;
      package = pkgs.whitesur-icon-theme;
    };
    font = {
      name = "SF Pro Text";
      size = 11;
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
      gtk-decoration-layout = "close,minimize,maximize:";
    };
    # Imports WhiteSur's gtk-4.0 css so libadwaita apps also get the macOS look
    gtk4.theme = {
      name = gtkTheme;
      package = pkgs.whitesur-gtk-theme;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
      gtk-decoration-layout = "close,minimize,maximize:";
    };
  };

  ### gsettings: what GTK/libadwaita, portals and Nautilus actually read on Wayland
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      gtk-theme = gtkTheme;
      icon-theme = iconTheme;
      cursor-theme = cursorTheme;
      cursor-size = 24;
      color-scheme = "prefer-dark";
      font-name = "SF Pro Text 11";
      document-font-name = "SF Pro Text 11";
      monospace-font-name = "SF Mono 11";
      font-antialiasing = "grayscale";
      font-hinting = "none";
      accent-color = "blue";
      enable-hot-corners = false;
      clock-format = "24h";
    };
    "org/gnome/desktop/wm/preferences" = {
      # Traffic lights on the left, exactly like macOS
      button-layout = "close,minimize,maximize:";
      titlebar-font = "SF Pro Text Bold 11";
    };
    "org/gnome/nautilus/preferences" = {
      default-folder-viewer = "icon-view";
      show-create-link = true;
    };
    "org/gnome/nautilus/icon-view".default-zoom-level = "medium";
    "org/gnome/TextEditor" = {
      custom-font = "SF Mono 12";
      use-system-font = false;
    };
  };

  ### ───── Qt → Kvantum WhiteSur ─────
  xdg.configFile."Kvantum/kvantum.kvconfig".text = ''
    [General]
    theme=WhiteSurDark
  '';
  xdg.configFile."qt5ct/qt5ct.conf".text = ''
    [Appearance]
    style=kvantum
    icon_theme=${iconTheme}
    custom_palette=false

    [Fonts]
    fixed="SF Mono,11,-1,5,50,0,0,0,0,0"
    general="SF Pro Text,11,-1,5,50,0,0,0,0,0"
  '';
  xdg.configFile."qt6ct/qt6ct.conf".text = ''
    [Appearance]
    style=kvantum
    icon_theme=${iconTheme}
    custom_palette=false

    [Fonts]
    fixed="SF Mono,11,-1,5,400,0,0,0,0,0,0,0,0,0,0,1"
    general="SF Pro Text,11,-1,5,400,0,0,0,0,0,0,0,0,0,0,1"
  '';

  ### ───── niri ─────
  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;

  ### ───── Noctalia ─────
  # macOS colour scheme, selectable in Settings → Color Scheme as "macOS"
  xdg.configFile."noctalia/colorschemes/macOS/macOS.json".source = ./noctalia/macOS.json;

  # settings.json stays writable (so the GUI keeps working): we deep-merge our macOS keys into it
  home.activation.noctaliaMacSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    cfg="${config.xdg.configHome}/noctalia/settings.json"
    run mkdir -p "$(dirname "$cfg")"
    if [ -L "$cfg" ]; then run rm -f "$cfg"; fi
    if [ -s "$cfg" ] && ${pkgs.jq}/bin/jq -e . "$cfg" >/dev/null 2>&1; then
      base="$cfg"
    else
      # Fresh install: tell Noctalia it's already on the current schema so no migration touches our values
      base=$(mktemp); echo '{"settingsVersion": 59}' > "$base"
    fi
    tmp=$(mktemp)
    ${pkgs.jq}/bin/jq -s '.[0] * .[1]' "$base" ${macSettingsJson} > "$tmp"
    run install -m 644 "$tmp" "$cfg"
    rm -f "$tmp"
  '';

  ### Wallpapers + one-shot script that sets the first one (Noctalia remembers your pick afterwards)
  home.file = (lib.mapAttrs' (n: src:
    lib.nameValuePair "Pictures/Wallpapers/macOS/${n}.jpg" { source = src; }) wallpapers) // {
    ".local/bin/tokuos-first-wallpaper" = {
      executable = true;
      text = ''
        #!/bin/sh
        marker="''${XDG_STATE_HOME:-$HOME/.local/state}/tokuos/wallpaper-set"
        [ -e "$marker" ] && exit 0
        # wait for noctalia to answer IPC
        for _ in $(seq 1 30); do
          noctalia-shell ipc call wallpaper set "${wallpaperDir}/Ventura-dark.jpg" all >/dev/null 2>&1 && {
            mkdir -p "$(dirname "$marker")"; touch "$marker"; exit 0; }
          sleep 1
        done
      '';
    };
  };

  ### ───── Terminal: Alacritty as Terminal.app ─────
  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        padding = { x = 14; y = 12; };
        opacity = 0.92;
        decorations = "None";
        dynamic_title = true;
      };
      font = {
        normal.family = "SF Mono";   # icons come from "Symbols Nerd Font Mono" via fontconfig
        size = 12;
      };
      cursor.style = { shape = "Beam"; blinking = "On"; };
      colors = {
        primary = { background = "#1e1e1e"; foreground = "#f5f5f7"; };
        cursor = { text = "#1e1e1e"; cursor = "#0a84ff"; };
        selection = { text = "CellForeground"; background = "#3f638b"; };
        normal = {
          black = "#1e1e1e"; red = "#ff453a"; green = "#32d74b"; yellow = "#ffd60a";
          blue = "#0a84ff"; magenta = "#bf5af2"; cyan = "#64d2ff"; white = "#e5e5ea";
        };
        bright = {
          black = "#636366"; red = "#ff6961"; green = "#30db5b"; yellow = "#ffe620";
          blue = "#409cff"; magenta = "#da8fff"; cyan = "#70d7ff"; white = "#ffffff";
        };
      };
    };
  };

  ### Starship prompt, minimal like zsh on macOS
  xdg.configFile."starship.toml".text = ''
    add_newline = false
    format = "$username$hostname$directory$git_branch$git_status$nix_shell$character"
    [character]
    success_symbol = "[❯](bold #0a84ff)"
    error_symbol = "[❯](bold #ff453a)"
    [directory]
    style = "bold #f5f5f7"
    truncation_length = 3
    [git_branch]
    symbol = " "
    style = "#bf5af2"
    [nix_shell]
    symbol = " "
    format = "[$symbol]($style)"
  '';

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    setSessionVariables = true;
  };

  programs.home-manager.enable = true;
}
