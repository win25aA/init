# SwayFX: мониторы, внешний вид, автозапуск и сочетания клавиш.
{ config, lib, pkgs, ... }:

let
  screenshotArea = pkgs.writeShellApplication {
    name = "screenshot-area-frozen";
    runtimeInputs = [ pkgs.coreutils pkgs.grim pkgs.imagemagick pkgs.slurp pkgs.sway pkgs.swayimg pkgs.wl-clipboard ];
    text = ''
      output_file="''${1:?Usage: screenshot-area-frozen OUTPUT_FILE}"
      tmpdir="$(mktemp -d)"
      viewer_pids=()

      cleanup() {
        if (( ''${#viewer_pids[@]} )); then
          kill "''${viewer_pids[@]}" 2>/dev/null || true
          wait "''${viewer_pids[@]}" 2>/dev/null || true
        fi
        rm -rf "$tmpdir"
      }
      trap cleanup EXIT

      # These positions and scales match the outputs configured below: scale 1.
      grim -o DVI-D-1 "$tmpdir/dvi.png"
      grim -o HDMI-A-1 "$tmpdir/hdmi.png"

      swaymsg 'focus output HDMI-A-1' >/dev/null
      swayimg --fullscreen --appid=screenshot-freeze --execute='swayimg.text.visible = false' "$tmpdir/hdmi.png" &
      viewer_pids+=("$!")
      swaymsg 'focus output DVI-D-1' >/dev/null
      swayimg --fullscreen --appid=screenshot-freeze --execute='swayimg.text.visible = false' "$tmpdir/dvi.png" &
      viewer_pids+=("$!")

      selection="$(slurp -f '%x %y %w %h')"
      read -r x y width height <<< "$selection"
      center_x=$(( x + width / 2 ))
      center_y=$(( y + height / 2 ))

      # The selected rectangle is cropped from the matching frozen monitor image.
      if (( center_x >= 1024 && center_x < 2464 && center_y >= 0 && center_y < 900 )); then
        image="$tmpdir/dvi.png"
        crop_x=$(( x - 1024 ))
        crop_y="$y"
      elif (( center_x >= 0 && center_x < 1024 && center_y >= 355 && center_y < 1123 )); then
        image="$tmpdir/hdmi.png"
        crop_x="$x"
        crop_y=$(( y - 355 ))
      else
        printf '%s\n' 'Selection is not inside a configured display.' >&2
        exit 1
      fi

      kill "''${viewer_pids[@]}" 2>/dev/null || true
      wait "''${viewer_pids[@]}" 2>/dev/null || true
      viewer_pids=()

      mkdir -p "$(dirname "$output_file")"
      magick "$image" -crop "''${width}x''${height}+''${crop_x}+''${crop_y}" +repage "$output_file"
      wl-copy --type image/png < "$output_file"
    '';
  };
in
lib.mkMerge [
  # SwayFX
  {
    wayland.windowManager.sway = {
      enable = true;
      package = null;
      checkConfig = false;

      config = {
        modifier = "Mod4";
        terminal = "kitty";
        bars = [ ];

        input."type:keyboard" = {
          xkb_layout = "us,ru";
          xkb_options = "grp:alt_shift_toggle";
        };

        # Мониторы этого ПК.
        output = {
          "DVI-D-1" = { mode = "1440x900@74.98Hz"; position = "1024 0"; scale = "1"; };
          "HDMI-A-1" = { mode = "1024x768@70.07Hz"; position = "0 355"; scale = "1"; };
        };
        workspaceOutputAssign =
          (map (n: { workspace = toString n; output = "DVI-D-1"; }) [ 1 2 3 4 5 ])
          ++ (map (n: { workspace = toString n; output = "HDMI-A-1"; }) [ 6 7 8 9 10 ]);

        # Внешний вид
        gaps = {
          inner = 5;
          outer = 10;
        };
        window = {
          border = 2;
          titlebar = false;
        };
        floating = {
          modifier = "Mod4";
          border = 2;
          titlebar = false;
        };
        # Автозапуск
      startup = [
          {
            command = "${pkgs.dbus}/bin/dbus-update-activation-environment --systemd WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP XDG_SESSION_TYPE";
          }
          { command = "swaync"; }
          { command = "gsr-ui"; }
          { command = "AmneziaVPN"; }
          { command = "vesktop"; }
          { command = "steam -silent"; }
          { command = "spotify"; }
        ];
      };

      extraConfig = ''
        include ~/.config/sway/matugen-colors.conf
        for_window [app_id="kitty"] floating enable
        for_window [floating] border pixel 2

        corner_radius 0
        blur disable
        shadows disable

        # Складываем окна в scratchpad, чтобы они не мешали при входе.
        # Учтены и Wayland app_id, и XWayland class.
        for_window [app_id="^([Vv]esktop)$"] move scratchpad
        for_window [class="^([Vv]esktop)$"] move scratchpad
        for_window [app_id="^([Ss]potify)$"] move scratchpad
        for_window [class="^([Ss]potify)$"] move scratchpad
        layer_effects "swaync-notification-window" {
          blur disable
          corner_radius 0
          shadows disable
        }
        layer_effects "swaync-control-center" {
          blur disable
          corner_radius 0
          shadows disable
        }
      '';
    };
  }

  {
    home.activation.initSwayColors = config.lib.dag.entryAfter [ "writeBoundary" ] ''
      sway_colors=${lib.escapeShellArg "${config.xdg.configHome}/sway/matugen-colors.conf"}
      swaync_colors=${lib.escapeShellArg "${config.xdg.configHome}/swaync/matugen.css"}
      waybar_colors=${lib.escapeShellArg "${config.xdg.configHome}/waybar/matugen.css"}
      wofi_colors=${lib.escapeShellArg "${config.xdg.configHome}/wofi/matugen.css"}
      if [ ! -e "$sway_colors" ] \
        || ! grep -q '^set \$matugen_background ' "$sway_colors" \
        || grep -q '^bar {' "$sway_colors" \
        || [ ! -s "$swaync_colors" ] \
        || [ ! -s "$waybar_colors" ] \
        || [ ! -s "$wofi_colors" ]; then
        wallpaper="$(cat "$HOME/.local/state/sway/wallpaper" 2>/dev/null || printf '%s' /etc/nixos/wallpapers/wallpapers.jpg)"
        ${pkgs.matugen}/bin/matugen image "$wallpaper" --type scheme-content --source-color-index 2
      fi
    '';
  }

  # Горячие клавиши
  (
    let
      mod = "Mod4";
      digits = [ 1 2 3 4 5 6 7 8 9 ];

      bindWorkspaces = builtins.listToAttrs (map (n: {
        name = "${mod}+${toString n}";
        value = "workspace number ${toString n}";
      }) digits);

      bindMove = builtins.listToAttrs (map (n: {
        name = "${mod}+Ctrl+${toString n}";
        value = "move container to workspace number ${toString n}; workspace number ${toString n}";
      }) digits);
    in
    {
      wayland.windowManager.sway.config = {
        keybindings =
          bindWorkspaces
          // bindMove
          // {
            "${mod}+0" = "workspace number 10";
            "${mod}+Ctrl+0" = "move container to workspace number 10; workspace number 10";

            "--whole-window ${mod}+button4" = "workspace next_on_output";
            "--whole-window ${mod}+button5" = "workspace prev_on_output";

            "${mod}+Left" = "focus left";
            "${mod}+Right" = "focus right";
            "${mod}+Up" = "focus up";
            "${mod}+Down" = "focus down";

            "--to-code ${mod}+f" = "fullscreen toggle";
            "--to-code ${mod}+q" = "kill";
            "--to-code ${mod}+v" = "floating toggle";
            "--to-code ${mod}+m" = "exit";
            "--to-code ${mod}+Shift+c" = "reload";

            "${mod}+space" = "exec wofi --show drun";
            "--to-code ${mod}+z" = "exec ${pkgs.swaynotificationcenter}/bin/swaync-client -t -sw";
            "--to-code ${mod}+Shift+s" = ''exec mkdir -p "$HOME/Pictures" && ${pkgs.sway-contrib.grimshot}/bin/grimshot savecopy output "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png"'';
            "--to-code ${mod}+Ctrl+s" = ''exec ${screenshotArea}/bin/screenshot-area-frozen "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png"'';

            "--whole-window ${mod}+BTN_SIDE" = "exec playerctl previous";
            "--whole-window ${mod}+BTN_EXTRA" = "exec playerctl next";
            "--whole-window ${mod}+button2" = "exec playerctl play-pause";

            "--to-code ${mod}+a" = "exec kitty";
            "--to-code ${mod}+e" = "exec thunar";
            "--to-code ${mod}+w" = "exec firefox";
            "--to-code ${mod}+t" = "exec AyuGram";
            "--to-code ${mod}+s" = "exec steam";

            # Показать/скрыть окна из scratchpad.
            "--to-code ${mod}+d" = ''[app_id="^([Vv]esktop)$"] scratchpad show; [class="^([Vv]esktop)$"] scratchpad show'';
            "--to-code ${mod}+c" = ''[app_id="^([Ss]potify)$"] scratchpad show; [class="^([Ss]potify)$"] scratchpad show'';
          };
      };
    }
  )

  # waybar

  {
    home.packages = [ pkgs.waybar ];

    xdg.configFile."swaync/config.json".text = builtins.toJSON {
      "ignore-gtk-theme" = true;
      cssPriority = "user";
      positionX = "right";
      positionY = "top";
      "notification-window-width" = 360;
      "notification-window-height" = 260;
      "control-center-width" = 360;
      "notification-body-image-height" = 100;
      "notification-body-image-width" = 200;
    };

    xdg.configFile."swaync/style.css".text = ''
      @import "matugen.css";

      * {
        font-family: monospace;
        font-size: 12px;
      }

      notificationwindow, blankwindow,
      .floating-notifications,
      .notification-row,
      .notification-row:focus {
        background: transparent;
      }

      .notification-row .notification-background {
        padding: 2px 4px;
      }

      .notification-row .notification-background .notification,
      .control-center .control-center-list .notification {
        background: @notification_bg;
        color: @notification_fg;
        border: 1px solid @notification_border;
        border-radius: 0;
        box-shadow: none;
        padding: 0;
      }

      .notification .notification-default-action {
        background: transparent;
        color: @notification_fg;
        border: none;
        border-radius: 0;
        box-shadow: none;
        padding: 4px;
      }

      .notification .notification-default-action:hover,
      .notification .notification-action > button:hover,
      .close-button:hover {
        background: @notification_hover;
      }

      .notification .notification-content {
        background: transparent;
        border-radius: 0;
        padding: 0;
      }

      .notification .summary {
        color: @notification_fg;
        font-size: 13px;
        font-weight: bold;
      }

      .notification .body,
      .notification .time {
        color: @notification_fg;
        font-size: 12px;
      }

      .notification .time {
        color: @notification_muted;
      }

      .notification .notification-action > button,
      .close-button {
        background: @notification_bg;
        color: @notification_fg;
        border: 1px solid @notification_border;
        border-radius: 0;
        box-shadow: none;
      }

      .notification .notification-action > button {
        margin: 2px;
        padding: 3px 6px;
      }

      .close-button {
        min-width: 18px;
        min-height: 18px;
        margin: 4px;
        padding: 0;
      }

      .control-center {
        background: @notification_bg;
        color: @notification_fg;
        border: 1px solid @notification_border;
        border-radius: 0;
        box-shadow: none;
      }
    '';

    xdg.configFile."waybar/config".text = builtins.toJSON (map (output: {
      layer = "top";
      position = "top";
      height = 19;
      spacing = 4;
      inherit output;
      modules-left = [ "sway/workspaces" ];
      modules-right =
        [ "cpu" "memory" "disk" "clock" ]
        ++ lib.optionals (output == "DVI-D-1") [ "tray" ];

      "sway/workspaces" = {
        all-outputs = false;
        format = "{name}";
        "disable-scroll" = true;
      };

      cpu = {
        interval = 5;
        format = "CPU {usage}%";
        tooltip = false;
      };

      memory = {
        interval = 5;
        format = "RAM {used}";
        tooltip = false;
      };

      disk = {
        interval = 5;
        path = "/";
        format = "DISK {free}";
        tooltip = false;
      };

      clock = {
        interval = 5;
        format = "{:%a %d %b %H:%M}";
        tooltip = false;
      };

      tray = {
        "icon-size" = 14;
        spacing = 3;
        tooltip = false;
      };
    }) [ "DVI-D-1" "HDMI-A-1" ]);

    xdg.configFile."waybar/style.css".text = ''
      @import "matugen.css";

      * {
        font-family: monospace;
        font-size: 10px;
        min-height: 0;
      }

      window#waybar {
        background-color: @background;
        color: @foreground;
      }

      #workspaces button {
        padding: 0 6px;
        color: @foreground;
        background: @background;
        border: none;
        border-radius: 0;
        box-shadow: none;
      }

      #workspaces button.focused {
        color: @on_primary;
        background: @primary;
      }

      #workspaces button.urgent {
        color: @on_error;
        background: @error;
      }

      #load, #memory, #disk, #clock, #tray {
        padding: 0 3px;
      }
    '';

    wayland.windowManager.sway.config.startup = [
      { command = "${pkgs.waybar}/bin/waybar"; }
    ];
  }
]
