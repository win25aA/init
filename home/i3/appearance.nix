# Оформление i3: панель, статус, уведомления и цвета.
{ config, lib, pkgs, ... }:

let
  # Запасная палитра, пока Matugen не запускался.
  fallbackI3Theme = pkgs.writeText "i3-matugen-colors.conf" ''
    client.focused #d7c4a9 #151311 #e7e1de #d0c5b8 #d7c4a9
    client.focused_inactive #988f85 #151311 #e7e1de #988f85 #988f85
    client.unfocused #4c463d #151311 #cfc5ba #4c463d #4c463d
    client.urgent #ffb4ab #ffb4ab #690005 #ffb4ab #ffb4ab
    client.background #151311

    set $bar_bg #151311
    set $bar_fg #e7e1de
    set $bar_sep #4c463d
    set $bar_primary #d7c4a9
    set $bar_on_primary #3a2e1c
    set $bar_error #ffb4ab
    set $bar_on_error #690005
  '';
in
{
  # Панель i3bar в отдельном файле: так ей доступны цвета из matugen-colors.conf.
  xdg.configFile."i3/bar.conf".text = ''
    bar {
      status_command ${pkgs.i3status}/bin/i3status
      position top
      mode dock
      hidden_state hide
      font pango:monospace 10px
      height 19
      tray_output DVI-D-0
      tray_padding 3
      colors {
        background $bar_bg
        statusline $bar_fg
        separator $bar_sep
        focused_workspace $bar_primary $bar_primary $bar_on_primary
        active_workspace $bar_bg $bar_bg $bar_fg
        inactive_workspace $bar_bg $bar_bg $bar_fg
        urgent_workspace $bar_error $bar_error $bar_on_error
        binding_mode $bar_error $bar_error $bar_on_error
      }
    }
  '';

  xsession.windowManager.i3.extraConfig = ''
    # Сначала цвета и переменные из Matugen, затем панель.
    include ~/.config/i3/matugen-colors.conf
    include ~/.config/i3/bar.conf
  '';

  home.activation.i3ThemeFallback = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if ! grep -qF 'set $bar_bg' "${config.xdg.configHome}/i3/matugen-colors.conf" 2>/dev/null; then
      run install -Dm644 ${fallbackI3Theme} "${config.xdg.configHome}/i3/matugen-colors.conf"
    fi
  '';

  programs.i3status = {
    enable = true;
    enableDefault = false;
    general = {
      colors = false;
      output_format = "i3bar";
      interval = 5;
    };
    modules = {
      cpu_usage = {
        position = 1;
        settings = {
          format = "CPU %usage";
          separator = false;
          separator_block_width = 7;
        };
      };
      memory = {
        position = 2;
        settings = {
          format = "RAM %used";
          separator = false;
          separator_block_width = 10;
        };
      };
      "disk /" = {
        position = 3;
        settings = {
          format = "DISK %avail";
          separator = false;
          separator_block_width = 10;
        };
      };
      "tztime local" = {
        position = 4;
        settings = {
          format = "%a %d %b %H:%M";
          separator = false;
          separator_block_width = 0;
        };
      };
    };
  };

  services.clipmenu = {
    enable = true;
    launcher = "rofi";
  };

  services.picom = {
    enable = true;
    settings = {
      backend = "glx";
      vsync = true;
      xrender-sync-fence = true;
      unredir-if-possible = false;
      use-damage = true;
    };
  };

  # Пакет picom создаёт свой автозапуск в /etc/xdg/autostart.
  # Скрываем его, чтобы не запускались два экземпляра.
  xdg.configFile."autostart/picom.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=picom
    Hidden=true
  '';

  services.dunst = {
    enable = true;
    settings = {
      global = {
        width = 400;
        height = "(0, 220)";
        origin = "top-right";
        offset = "(12, 32)";
        frame_width = 1;
        frame_color = "#d7c4a9";
        separator_color = "#4c463d";
        font = "FreeMono 11";
        format = "<span font='FreeMono 8' alpha='65%%'>%a</span>\\n<span font='FreeMono Bold 12'>%s</span>\\n<span font='FreeMono 11'>%b</span>";
        markup = "full";
        alignment = "left";
        vertical_alignment = "center";
        line_height = 2;
        padding = 12;
        horizontal_padding = 16;
        text_icon_padding = 14;
        gap_size = 10;
        show_age_threshold = 60;
        icon_position = "left";
        max_icon_size = 44;
        enable_recursive_icon_lookup = true;
        icon_theme = "Papirus-Dark, hicolor";
        progress_bar = true;
        progress_bar_height = 3;
        progress_bar_frame_width = 0;
        progress_bar_horizontal_alignment = "left";
        progress_bar_min_width = 120;
        progress_bar_max_width = 320;
      };
      urgency_low = {
        background = "#151311";
        foreground = "#cfc5ba";
        frame_color = "#4c463d";
        timeout = 5;
      };
      urgency_normal = {
        background = "#151311";
        foreground = "#e7e1de";
        frame_color = "#d7c4a9";
        timeout = 10;
      };
      urgency_critical = {
        background = "#ffb4ab";
        foreground = "#690005";
        frame_color = "#ffb4ab";
        timeout = 0;
      };
    };
  };

  systemd.user.services.clipmenu.Unit.ConditionEnvironment = [ "DISPLAY" ];
  systemd.user.services.picom.Unit.ConditionEnvironment = [ "DISPLAY" ];
  systemd.user.services.dunst.Install.WantedBy = [ "graphical-session.target" ];
  systemd.user.services.dunst.Unit.ConditionEnvironment = [ "DISPLAY" ];
}
