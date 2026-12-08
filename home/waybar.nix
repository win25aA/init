# Две маленькие панели на основном мониторе, без полосы между ними.
{ config, lib, pkgs, ... }:

let
  # Отступы зависят от ширины DVI-D-1 (1440 логических пикселей).
  mainOutput = "DVI-D-1";
  outputWidth = 1440;
  clockWidth = 110;
  trayWidth = 200;
  colorsPath = "${config.xdg.configHome}/waybar/colors.css";
  templatePath = "${config.xdg.configHome}/matugen/waybar-colors.css";
  # Первичная генерация не трогает другие шаблоны Matugen.
  seedConfig = pkgs.writeText "waybar-matugen-seed.toml" ''
    [config]
    image_mode = "dark"

    [templates.waybar]
    input_path = "${templatePath}"
    output_path = "${colorsPath}"
  '';
in
{
  programs.waybar = {
    enable = true;
    systemd.enable = false; # Запуск из Hyprland и Sway.
    settings = [
      {
        name = "clock-corner";
        output = mainOutput;
        position = "top";
        layer = "top";
        height = 36;
        margin-right = outputWidth - clockWidth;
        exclusive = false;
        modules-left = [ "clock" ];
        clock = {
          format = "{:%H:%M}";
          tooltip-format = "{:%d.%m.%Y}";
        };
      }
      {
        name = "tray-corner";
        output = mainOutput;
        position = "top";
        layer = "top";
        height = 36;
        margin-left = outputWidth - trayWidth;
        exclusive = false;
        modules-right = [ "tray" ];
        tray = {
          icon-size = 16;
          spacing = 6;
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
        font-size: 15px;
        font-weight: 700;
        padding: 0 32px 0 10px;
        background-color: transparent;
        background-image:
          linear-gradient(135deg, alpha(@waybar_bg, 0.92) 50%, transparent 50%),
          linear-gradient(alpha(@waybar_bg, 0.92), alpha(@waybar_bg, 0.92));
        background-size: 32px 100%, 100% 100%;
        background-position: right top, -32px top;
        background-repeat: no-repeat;
      }
      #tray {
        padding: 0 10px 0 32px;
        background-color: transparent;
        background-image:
          linear-gradient(225deg, alpha(@waybar_bg, 0.92) 50%, transparent 50%),
          linear-gradient(alpha(@waybar_bg, 0.92), alpha(@waybar_bg, 0.92));
        background-size: 32px 100%, 100% 100%;
        background-position: left top, 32px top;
        background-repeat: no-repeat;
      }
      tooltip {
        background: @waybar_bg;
        color: @waybar_fg;
      }
    '';
  };

  # Тот же Matugen и та же палитра, что у остальных приложений.
  xdg.configFile."matugen/config.toml".text = ''
    [templates.waybar]
    input_path = "${templatePath}"
    output_path = "${colorsPath}"
    post_hook = "${pkgs.procps}/bin/pkill -u winarowk -USR2 -x waybar || true"
  '';
  xdg.configFile."matugen/waybar-colors.css".text = ''
    @define-color waybar_bg {{colors.surface_container.default.hex}};
    @define-color waybar_fg {{colors.on_surface.default.hex}};
  '';

  # Первый запуск: текущие обои основного монитора из Noctalia.
  # При следующих изменениях обоев существующий хук запускает общий Matugen.
  home.activation.seedWaybarColors = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    if [[ ! -v DRY_RUN && ! -s ${lib.escapeShellArg colorsPath} ]]; then
      wallpaper="$(${pkgs.python3}/bin/python3 - <<'PYTHON' || true
import os
import tomllib

try:
    with open(os.path.expanduser("${config.xdg.stateHome}/noctalia/settings.toml"), "rb") as f:
        cfg = tomllib.load(f).get("wallpaper", {})
    path = (cfg.get("monitors", {}).get("DVI-D-1", {}).get("path")
            or cfg.get("last", {}).get("path")
            or cfg.get("default", {}).get("path", ""))
    print(os.path.expanduser(path))
except (OSError, ValueError, TypeError):
    pass
PYTHON
      )"
      if [[ -n "$wallpaper" && -f "$wallpaper" ]]; then
        ${pkgs.matugen}/bin/matugen -c ${seedConfig} image "$wallpaper" --type scheme-content --source-color-index 0 || true
      fi
      if [[ ! -s ${lib.escapeShellArg colorsPath} ]]; then
        echo "Не удалось получить палитру обоев для Waybar; используются временные цвета." >&2
        mkdir -p ${lib.escapeShellArg "${config.xdg.configHome}/waybar"}
        printf '%s\n' '@define-color waybar_bg #1c1b1f;' '@define-color waybar_fg #e6e1e5;' > ${lib.escapeShellArg colorsPath}
      fi
    fi
  '';
}
