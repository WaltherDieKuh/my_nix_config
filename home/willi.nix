# user configuration
{
  config,
  pkgs,
  lib,
  inputs,
  ...
}: {
  home.packages = with pkgs; [
    magicq
    pavucontrol
    monocraft
    networkmanagerapplet
    pasystray
    brightnessctl
    # hyprpaper removed (old Hyprland-specific setup)
    swaylock
    jetbrains-toolbox
    tor-browser
    lmms
    opencode
    claude-code
    gnupg
  ];

  programs = {
    home-manager.enable = true;
    antigravity-cli.enable = true;
    fastfetch.enable = true;
    vscode.enable = true;
    vesktop.enable = true;
    eza.enable = true;
    bat.enable = true;

    fish = {
      enable = true;
      interactiveShellInit = ''
        # Zwingt Fish dazu, runde Ecken korrekt als Breite 1 zu berechnen
        set -g fish_ambiguous_width 1
      '';
    };

    password-store = {
      enable = true;
      # pass-import ist wichtig für den Google-CSV Import!
      package = pkgs.pass.withExtensions (exts: [exts.pass-import]);
      settings = {};
    };

    browserpass = {
      enable = true;
      browsers = ["firefox"];
    };
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };

  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-rofi;
    # Zeit in Sekunden, bis das Passwort nach inaktivität vergessen wird (hier 24 Stunden)
    defaultCacheTtl = 86400;
    # Maximale absolute Zeit in Sekunden, bis das Passwort zwingend neu eingegeben werden muss (hier 3 Tage)
    maxCacheTtl = 259200;
  };

  services.playerctld.enable = true;

  fonts.fontconfig.enable = true;

  # Dux Shell (Quickshell-basiert) statt waybar
  programs.dank-material-shell = {
    enable = true;

    # Deklarative Shell-Einstellungen (landen in ~/.config/dms/settings.json)
    settings = {
      enableRippleEffects = false;
      blurBorderEnabled = true;
      blurBorderOpacity = 0.27;
      dockConfigs = [
        {
          id = "dock";
          name = "Dock";
          enabled = true;
          screenPreferences = [ "all" ];
          showOnLastDisplay = true;
          position = 3;
          mode = "compact";
          taskbarAlign = "center";
          widgetExpansion = "popout";
          iconSize = 42;
          spacing = 8;
          itemSpacing = 16;
          margin = 8;
          bottomGap = 0;
          transparency = 1;
          followInterfaceStyle = true;
          autoHide = true;
          smartAutoHide = false;
          useOverlayLayer = false;
          editOnRightClick = false;
          showOnFullscreen = false;
          openOnOverview = false;
          groupByApp = false;
          separatePinnedAndRunningApps = false;
          restoreSpecialWorkspaceOnClick = false;
          isolateDisplays = false;
          indicatorStyle = "circle";
          borderEnabled = false;
          borderColor = "surfaceText";
          borderOpacity = 1;
          borderThickness = 1;
          launcherEnabled = true;
          launcherLogoMode = "os";
          launcherLogoCustomPath = "";
          launcherLogoColorOverride = "";
          launcherLogoSizeOffset = 0;
          launcherLogoBrightness = 0.5;
          launcherLogoContrast = 1;
          maxVisibleApps = 0;
          maxVisibleRunningApps = 0;
          showOverflowBadge = true;
          showTrash = false;
          trashFileManager = "default";
          trashCustomCommand = "";
          magnification = false;
          magnificationScale = 130;
          magnificationProfile = "parabolic";
          magnificationExpand = false;
          order = [ ];
          widgets = [
            {
              id = "dock_launcher";
              widgetId = "dockLauncher";
              enabled = true;
            }
            {
              id = "dock_apps";
              widgetId = "appsDock";
              enabled = true;
              appsDockColorizeActive = false;
              appsDockActiveColorMode = "secondary";
            }
            {
              id = "dock_trash";
              widgetId = "dockTrash";
              enabled = true;
            }
          ];
        }
      ];
      popupTransparency = lib.mkForce 0.79;
      dmsWindowsFloatingSeeded = [ "niri" ];
      containerSaturation = 100;
      blurForegroundLayers = false;
      blurLayerOutlineOpacity = 0.2;
      niriOverviewLauncherStyle = "spotlight";
      launcherStyle = "full";
      connectedFrameBarStyleBackups = { };
      barConfigs = [
        {
          attachToScreenEdge = false;
          autoHide = false;
          autoHideDelay = 250;
          autoHideStrict = false;
          barInsetPadding = -1;
          barLengthMode = "full";
          barLengthPadding = 0;
          barLengthPercent = 80;
          batteryColorMode = "theme";
          borderColor = "surfaceText";
          borderEnabled = false;
          borderOpacity = 1;
          borderThickness = 1;
          bottomGap = 0;
          centerWidgets = [ "music" "clock" "weather" ];
          clickActionFollowMouse = false;
          clickThrough = false;
          enabled = true;
          followInterfaceStyle = false;
          fontScale = 1;
          gothCornerRadiusOverride = false;
          gothCornerRadiusValue = 12;
          gothCornersEnabled = false;
          hoverPopoutDelay = 150;
          hoverPopouts = false;
          iconScale = 1;
          id = "default";
          innerPadding = 2;
          leftWidgets = [ "launcherButton" "workspaceSwitcher" "focusedWindow" ];
          maximizeDetection = true;
          maximizeWidgetIcons = false;
          maximizeWidgetText = false;
          middleClickAction = "none";
          name = "Main Bar";
          noBackground = false;
          openOnOverview = false;
          popupGapsAuto = true;
          popupGapsManual = 4;
          position = 0;
          rightClickAction = "none";
          rightWidgets = [ "systemTray" "clipboard" "cpuUsage" "notificationButton" "battery" "controlCenterButton" ];
          screenPreferences = [ "all" ];
          scrollEnabled = true;
          scrollXBehavior = "focusWindow";
          scrollYBehavior = "workspace";
          shadowColorMode = "default";
          shadowCustomColor = "#000000";
          shadowDirection = "top";
          shadowDirectionMode = "inherit";
          shadowIntensity = 0;
          shadowOpacity = 60;
          showOnLastDisplay = true;
          showOnWindowsOpen = false;
          spacing = 4;
          squareCorners = false;
          surfaceColor = "default";
          surfaceCustomColor = "#6750A4";
          transparency = 1;
          useOverlayLayer = false;
          visible = true;
          widgetFollowInterfaceStyle = true;
          widgetOutlineColor = "primary";
          widgetOutlineEnabled = false;
          widgetOutlineOpacity = 1;
          widgetOutlineThickness = 1;
          widgetPadding = 8;
          widgetStyle = "pills";
          widgetTransparency = 1;
        }
        {
          attachToScreenEdge = false;
          autoHide = false;
          autoHideDelay = 250;
          autoHideStrict = false;
          barInsetPadding = -1;
          barLengthMode = "full";
          barLengthPadding = 0;
          barLengthPercent = 80;
          batteryColorMode = "theme";
          borderColor = "surfaceText";
          borderEnabled = false;
          borderOpacity = 1;
          borderThickness = 1;
          bottomGap = 0;
          centerWidgets = [ "music" "clock" "weather" ];
          clickActionFollowMouse = false;
          clickThrough = false;
          enabled = false;
          followInterfaceStyle = false;
          fontScale = 1;
          gothCornerRadiusOverride = false;
          gothCornerRadiusValue = 12;
          gothCornersEnabled = false;
          hoverPopoutDelay = 150;
          hoverPopouts = false;
          iconScale = 1;
          id = "dot1793452502589";
          innerPadding = 2;
          leftWidgets = [ "launcherButton" "workspaceSwitcher" "focusedWindow" ];
          maximizeDetection = true;
          maximizeWidgetIcons = false;
          maximizeWidgetText = false;
          middleClickAction = "none";
          name = "Punkt";
          noBackground = false;
          openOnOverview = false;
          popupGapsAuto = true;
          popupGapsManual = 4;
          position = 0;
          rightClickAction = "none";
          rightWidgets = [ "systemTray" "clipboard" "cpuUsage" "notificationButton" "battery" "controlCenterButton" ];
          screenPreferences = [ "all" ];
          scrollEnabled = true;
          scrollXBehavior = "focusWindow";
          scrollYBehavior = "workspace";
          shadowColorMode = "default";
          shadowCustomColor = "#000000";
          shadowDirection = "top";
          shadowDirectionMode = "inherit";
          shadowIntensity = 0;
          shadowOpacity = 60;
          showOnLastDisplay = true;
          showOnWindowsOpen = false;
          spacing = 4;
          squareCorners = false;
          surfaceColor = "default";
          surfaceCustomColor = "#6750A4";
          transparency = 1;
          useOverlayLayer = false;
          visible = true;
          widgetFollowInterfaceStyle = true;
          widgetOutlineColor = "primary";
          widgetOutlineEnabled = false;
          widgetOutlineOpacity = 1;
          widgetOutlineThickness = 1;
          widgetPadding = 8;
          widgetStyle = "pills";
          widgetTransparency = 1;
          island = false;
          dot = true;
        }
      ];
      desktopWidgetInstances = [
        {
          id = "dw_1793452941010_vws18x2m4";
          widgetType = "systemMonitor";
          name = "System Monitor";
          enabled = false;
          config = {
            showHeader = true;
            transparency = 0.8;
            colorMode = "primary";
            customColor = "#ffffff";
            showCpu = true;
            showCpuGraph = true;
            showCpuTemp = true;
            showGpuTemp = false;
            gpuPciId = "";
            showMemory = true;
            showMemoryGraph = true;
            showNetwork = true;
            showNetworkGraph = true;
            showDisk = true;
            showTopProcesses = false;
            topProcessCount = 3;
            topProcessSortBy = "cpu";
            layoutMode = "auto";
            graphInterval = 60;
            displayPreferences = [ "all" ];
            showOnOverlay = false;
          };
        }
      ];
      builtInPluginSettings = {
        dms_qr_generator = {
          trigger = "qrg";
        };
        dms_power = {
          trigger = "pw";
        };
        dms_clipboard_search = {
          trigger = "cb";
        };
        dms_settings_search = {
          trigger = "?";
        };
      };
      frameEnabled = false;
    };
  };

  home.stateVersion = "25.05";

  # Niri user config moved to a separate file to keep this file tidy

  imports = [
    inputs.dms.homeModules.dank-material-shell
    ../modules/stylix.nix
    ../modules/stylix-home.nix
    ../modules/rofi/rofi.nix
    ../modules/niri.nix
    ../modules/firefox.nix
    ../modules/nautilus.nix
    ../modules/starship.nix
    ../modules/nextcloud-client.nix
    ./aliasse.nix
    ./niri-home.nix
  ];
}
