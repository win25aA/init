# Оформление i3: панель i3bar, статусная строка i3status и уведомления dunst.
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
  home.activation.i3ThemeFallback = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if ! grep -qF 'set $bar_bg' "${config.xdg.configHome}/i3/matugen-colors.conf" 2>/dev/null; then
      run install -Dm644 ${fallbackI3Theme} "${config.xdg.configHome}/i3/matugen-colors.conf"
    fi
  '';

  # Панель i3bar: один бар на все выводы, трей как в Waybar только на DVI-D-0.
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
          # %usage уже включает знак процента.
          format = "CPU %usage";
          separator = false;
          # Промежутки как в Waybar: 4px spacing + отступы модулей.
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

  services.picom = {
    enable = true;
    settings = {
      backend = "glx";
      vsync = true;
      glx-no-stencil = true;
      glx-no-rebind-pixmap = true;
      xrender-sync-fence = true;
      unredir-if-possible = false;
      use-damage = true;
    };
  };

  services.dunst = {
    enable = true;
    settings = {
      global = {
        width = 360;
        height = 260;
        origin = "top-right";
        offset = "12x32";
        font = "Monospace 12";
        # Заголовок 13px bold, текст 12px — как .summary/.body в swaync style.css.
        format = "<span font='Monospace Bold 13'>%s</span>\\n%b";
        alignment = "left";
        frame_width = 1;
        frame_color = "#d7c4a9";
        separator_color = "#4c463d";
        corner_radius = 0;
        # Отступы и зазор как в swaync (.notification-background 2px 4px,
        # spacing ~8px между уведомлениями, без линии-сепаратора).
        horizontal_padding = 6;
        vertical_padding = 6;
        text_icon_padding = 8;
        gap_size = 8;
        separator_width = 0;
        show_age_threshold = 60;
        icon_position = "left";
        max_icon_size = 100;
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

  # Модуль dunst в Home Manager не задаёт WantedBy — стартуем вместе с графической сессией.
  # DISPLAY импортируется в systemd только в X11-сессиях (xsession), а в sway его нет,
  # поэтому dunst не стартует и не перехватывает уведомления у swaync.
  systemd.user.services.dunst.Install.WantedBy = [ "graphical-session.target" ];
  systemd.user.services.dunst.Service.ConditionEnvironment = [ "DISPLAY" ];
  systemd.user.services.picom.Service.ConditionEnvironment = [ "DISPLAY" ];
}
