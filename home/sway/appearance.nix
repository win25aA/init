# SwayNC и Waybar: конфигурация, стили и запуск панели.
{ pkgs, ... }:

{
  home.packages = [ pkgs.waybar ];

  # JSON и CSS SwayNC хранятся прямо в Home Manager, без отдельных файлов-источников.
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

  # Отдельная панель для каждого монитора; системный трей отображается только на главном.
  xdg.configFile."waybar/config".text = builtins.toJSON [
    {
      # Панель на основном мониторе (DVI-D-1) — с системным треем.
      layer = "top";
      position = "top";
      height = 19;
      spacing = 4;
      output = "DVI-D-1";
      modules-left = [ "sway/workspaces" ];
      modules-right = [ "cpu" "memory" "disk" "clock" "tray" ];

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
    }

    {
      # Панель на втором мониторе (HDMI-A-1) — без системного трея.
      layer = "top";
      position = "top";
      height = 19;
      spacing = 4;
      output = "HDMI-A-1";
      modules-left = [ "sway/workspaces" ];
      modules-right = [ "cpu" "memory" "disk" "clock" ];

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
    }
  ];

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
