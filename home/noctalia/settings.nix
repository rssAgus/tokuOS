# Noctalia settings that make it look like macOS (Sonoma / Sequoia, pre-Tahoe).
# These are deep-merged INTO ~/.config/noctalia/settings.json on every rebuild,
# so you can still tweak anything else from Noctalia's GUI; only these keys get re-applied.
{
  bar = {
    # Menu bar: edge to edge, thin, translucent, no pills
    barType = "simple";
    position = "top";
    density = "compact";
    showCapsule = false;
    showOutline = false;
    outerCorners = false;
    backgroundOpacity = 0.72;
    marginVertical = 0;
    marginHorizontal = 0;
    widgetSpacing = 10;
    fontScale = 1.0;
    displayMode = "always_visible";
    rightClickAction = "controlCenter";

    widgets = {
      #   App name   Spaces
      left = [
        { id = "Launcher"; icon = "brand-apple-filled"; useDistroLogo = false; }
        { id = "ActiveWindow"; showIcon = false; showText = true; maxWidth = 220; hideMode = "hidden"; }
        { id = "Workspace"; labelMode = "none"; hideUnoccupied = true; pillSize = 0.5; }
      ];
      center = [ ];
      # Status items …  Spotlight  Control Center  Clock
      right = [
        { id = "Tray"; drawerEnabled = true; colorizeIcons = false; }
        { id = "MediaMini"; }
        { id = "Battery"; displayMode = "graphic-clean"; hideIfNotDetected = true; }
        { id = "Bluetooth"; displayMode = "onhover"; }
        { id = "Network"; displayMode = "onhover"; }
        { id = "Volume"; displayMode = "onhover"; }
        { id = "Launcher"; icon = "search"; useDistroLogo = false; }
        { id = "ControlCenter"; icon = "adjustments-horizontal"; useDistroLogo = false; }
        # "Thu 18 Dec  14:05" — macOS order, 24h
        { id = "Clock"; formatHorizontal = "ddd d MMM  HH:mm"; tooltipFormat = "dddd d MMMM yyyy"; }
        { id = "NotificationHistory"; }
      ];
    };
  };

  dock = {
    enabled = true;
    position = "bottom";
    dockType = "floating";
    displayMode = "exclusive";      # windows never hide behind it, like the macOS Dock
    backgroundOpacity = 0.6;
    floatingRatio = 1.0;
    size = 1.1;
    colorizeIcons = false;
    showLauncherIcon = true;         # Launchpad
    launcherPosition = "start";
    launcherUseDistroLogo = false;
    launcherIcon = "layout-grid";
    groupApps = true;
    groupIndicatorStyle = "dots";
    inactiveIndicators = false;
    showDockIndicator = true;        # little dot under running apps
    indicatorColor = "secondary";     # macOS-grey dot
    indicatorOpacity = 0.8;
    indicatorThickness = 4;
    pinnedApps = [
      "org.gnome.Nautilus"
      "firefox"
      "Alacritty"
      "codium"
      "obsidian"
      "vesktop"
      "com.spotify.Client"
      "org.gnome.TextEditor"
    ];
  };

  general = {
    radiusRatio = 1.15;
    iRadiusRatio = 1.15;
    boxRadiusRatio = 1.15;
    screenRadiusRatio = 1.0;
    # MacBook display: black rounded corners at the top of the screen
    showScreenCorners = true;
    forceBlackScreenCorners = true;
    enableShadows = true;
    enableBlurBehind = true;
    shadowDirection = "bottom";
    shadowOffsetX = 0;
    shadowOffsetY = 6;
    animationSpeed = 1.15;
    # Lock screen big clock, macOS style "14:05" on top
    clockStyle = "custom";
    clockFormat = "HH:mm";
    compactLockScreen = false;
    lockScreenBlur = 0.6;
    lockScreenTint = 0.2;
    showChangelogOnStartup = false;
  };

  ui = {
    fontDefault = "SF Pro Text";
    fontFixed = "SF Mono";
    panelBackgroundOpacity = 0.82;
    translucentWidgets = true;
    boxBorderEnabled = true;
    panelsAttachedToBar = false;     # popovers float under the menu bar
    scrollbarAlwaysVisible = false;
  };

  appLauncher = {
    # Spotlight
    position = "center";
    viewMode = "list";
    iconMode = "native";             # real WhiteSur app icons
    showCategories = false;
    sortByMostUsed = true;
    enableClipboardHistory = true;
    terminalCommand = "alacritty -e";
  };

  controlCenter.position = "close_to_bar_button";

  notifications = {
    location = "top_right";
    backgroundOpacity = 0.85;
  };

  osd = {
    location = "top_right";
    backgroundOpacity = 0.85;
  };

  colorSchemes = {
    useWallpaperColors = false;
    predefinedScheme = "macOS";       # ~/.config/noctalia/colorschemes/macOS/macOS.json
    darkMode = true;
    syncGsettings = true;
  };

  wallpaper = {
    enabled = true;
    directory = "~/Pictures/Wallpapers/macOS";
    fillMode = "crop";
    overviewEnabled = true;          # blurred wallpaper behind Mission Control
    overviewBlur = 0.5;
    overviewTint = 0.3;
    transitionType = [ "fade" ];
  };

  location = {
    use12hourFormat = false;
    firstDayOfWeek = 1;
  };
}
