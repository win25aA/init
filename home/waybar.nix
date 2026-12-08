# Прозрачная панель с двумя небольшими угловыми модулями.
{ config, ... }:

let
  mainOutput = "DVI-D-1";
  colorsPath = "${config.xdg.configHome}/waybar/colors.css";

in
{
  programs.waybar = {
    enable = true;
    systemd.enable = false; # Запуск из Hyprland и Sway.
    settings = [
      {
        name = "corners";
        output = mainOutput;
        position = "top";
        layer = "top";
        height = 28;
        # Резервируем верхнюю кромку, чтобы окна не заходили под часы и трей.
        exclusive = true;
        modules-left = [ "clock" ];
        modules-right = [ "tray" ];
        clock = {
          format = "{:%H:%M}";
          tooltip-format = "{:%d.%m.%Y}";
        };
        tray = {
          icon-size = 15;
          spacing = 5;
        };
      }
    ];
    style = ''
      @import url("file://${colorsPath}");

      * {
        border: none;
        min-height: 0;
        font-family: "DejaVu Sans", sans-serif;
        font-size: 12px;
      }
      window#waybar {
        background: transparent;
        color: @waybar_fg;
      }
      /* Диагональные срезы: сверху шире, снизу уже, без скруглений. */
      #clock {
        color: @waybar_fg;
        font-size: 14px;
        font-weight: 700;
        padding: 0 28px 0 10px;
        background-color: transparent;
        background-image:
          linear-gradient(135deg, @waybar_bg 50%, transparent 50%),
          linear-gradient(@waybar_bg, @waybar_bg);
        background-size: 28px 100%, 100% 100%;
        background-position: right top, -28px top;
        background-repeat: no-repeat;
      }
      #tray {
        padding: 0 10px 0 28px;
        background-color: transparent;
        background-image:
          linear-gradient(225deg, @waybar_bg 50%, transparent 50%),
          linear-gradient(@waybar_bg, @waybar_bg);
        background-size: 28px 100%, 100% 100%;
        background-position: left top, 28px top;
        background-repeat: no-repeat;
      }
      tooltip {
        background: @waybar_bg;
        color: @waybar_fg;
      }
    '';
  };
}
