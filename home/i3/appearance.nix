# Waybar для i3 использует отдельный конфиг, чтобы не затронуть панель Sway.
{ lib, pkgs, config, ... }:

let
  outputs = [ "DVI-D-1" "HDMI-A-1" ];
in
{
  # Rofi открывает приложения по Super+Space; тема Matugen создаётся отдельно.
  xdg.configFile."rofi/config.rasi".text = ''
    configuration {
      modi: "drun";
      show-icons: false;
      font: "FreeMono 11";
      terminal: "kitty";
    }

    @theme "matugen.rasi"
  '';

  xdg.configFile."waybar/config-i3".text = builtins.toJSON (map (output: {
    layer = "top";
    position = "top";
    height = 19;
    spacing = 4;
    inherit output;
    modules-left = [ "i3/workspaces" ];
    modules-right =
      [ "cpu" "memory" "disk" "clock" ]
      ++ lib.optionals (output == "DVI-D-1") [ "tray" ];

    "i3/workspaces" = {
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
  }) outputs);

  xsession.windowManager.i3.config.startup = [
    {
      command = "${pkgs.waybar}/bin/waybar -c ${config.xdg.configHome}/waybar/config-i3";
      notification = false;
    }
  ];
}
