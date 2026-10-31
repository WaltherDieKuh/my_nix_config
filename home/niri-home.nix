{
  ...
}: {
  # Niri user config (moved out of willi.nix to keep it tidy)
  xdg.configFile."niri/config.kdl".text = ''
    // Niri config (KDL)
    input {
      keyboard {
        xkb {
          layout "de"
          variant "nodeadkeys"
        }
      }

      touchpad {
        tap
      }

      mouse {
        accel-profile "flat"
      }
    }

    layout {
      gaps 5
      default-column-width { proportion 0.5; }
      background-color "#000000"

      focus-ring {
        off
      }

      border {
        off
      }
    }

    overview {
      backdrop-color "#000000"
    }

    // Dux Shell soll die doppelten Tray-Icons von nm-applet/blueman/pasystray ausblenden
    // (DMS bringt eigene WLAN-/Bluetooth-/Audio-Anzeigen mit)
    environment {
      DMS_HIDE_TRAYIDS "nm-applet,blueman,pasystray"
    }

    spawn-at-startup "dms" "run"
    spawn-at-startup "nextcloud" "--background"
    spawn-at-startup "xwayland-satellite"

    window-rule {
      match app-id="pavucontrol"
      open-floating true
    }

    window-rule {
      match app-id="nm-connection-editor"
      open-floating true
    }

    binds {
      Mod+T { spawn "kitty"; }
      Mod+Shift+T { spawn "bash" "-c" "target_id=$(niri msg -j focused-window | cut -d: -f2 | cut -d, -f1); kitty & sleep 0.22; niri msg action focus-window --id $target_id; niri msg action consume-window-into-column"; }
      Mod+Q { close-window; }
      Mod+M { quit; }
      Mod+E { spawn "nautilus"; }
      Mod+Space { spawn "rofi" "-show" "drun"; }
      Mod+F { spawn "firefox"; }
      Mod+D { spawn "emote"; }
      Mod+W { spawn "dms" "ipc" "call" "wallpaper" "next"; }
      Mod+Shift+W { spawn "dms" "ipc" "call" "wallpaper" "prev"; }
      Mod+Return { maximize-column; }
      Mod+Shift+Return { consume-window-into-column; }

      Mod+V { toggle-window-floating; }

      Mod+H { focus-column-left; }
      Mod+L { focus-column-right; }
      Mod+K { focus-workspace-up; }
      Mod+J { focus-workspace-down; }
      Mod+left { focus-column-left; }
      Mod+right { focus-column-right; }
      Mod+up { focus-workspace-up; }
      Mod+down { focus-workspace-down; }

      Mod+Shift+K { focus-window-up; }
      Mod+Shift+J { focus-window-down; }
      Mod+Shift+up { focus-window-up; }
      Mod+Shift+down { focus-window-down; }

      Mod+Shift+L { spawn "swaylock" "-f" "-c" "000000" "--indicator-idle-visible"; }

      Mod+1 { focus-workspace 1; }
      Mod+2 { focus-workspace 2; }
      Mod+3 { focus-workspace 3; }
      Mod+4 { focus-workspace 4; }
      Mod+5 { focus-workspace 5; }
      Mod+6 { focus-workspace 6; }
      Mod+7 { focus-workspace 7; }
      Mod+8 { focus-workspace 8; }
      Mod+9 { focus-workspace 9; }

      Mod+Shift+1 { move-column-to-workspace 1; }
      Mod+Shift+2 { move-column-to-workspace 2; }
      Mod+Shift+3 { move-column-to-workspace 3; }
      Mod+Shift+4 { move-column-to-workspace 4; }
      Mod+Shift+5 { move-column-to-workspace 5; }
      Mod+Shift+6 { move-column-to-workspace 6; }
      Mod+Shift+7 { move-column-to-workspace 7; }
      Mod+Shift+8 { move-column-to-workspace 8; }
      Mod+Shift+9 { move-column-to-workspace 9; }

      Mod+WheelScrollDown cooldown-ms=150 { focus-workspace-down; }
      Mod+WheelScrollUp   cooldown-ms=150 { focus-workspace-up; }

      XF86AudioMute         allow-when-locked=true { spawn "swayosd-client" "--output-volume" "mute-toggle"; }
      XF86AudioMicMute      allow-when-locked=true { spawn "swayosd-client" "--input-volume" "mute-toggle"; }
      XF86AudioRaiseVolume  allow-when-locked=true { spawn "swayosd-client" "--output-volume" "raise"; }
      XF86AudioLowerVolume  allow-when-locked=true { spawn "swayosd-client" "--output-volume" "lower"; }
      XF86MonBrightnessUp   allow-when-locked=true { spawn "swayosd-client" "--brightness" "raise"; }
      XF86MonBrightnessDown allow-when-locked=true { spawn "swayosd-client" "--brightness" "lower"; }

      Print { spawn "bash" "-c" "grim -g \"$(slurp)\" - | wl-copy"; }
    }
  '';
}
