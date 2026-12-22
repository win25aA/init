# Основные настройки SwayFX: мониторы, оформление окон и автозапуск.
{ pkgs, ... }:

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

      # Физические выходы, режимы и фиксированные обои; имена совпадают с swaymsg -t get_outputs.
      output = {
        "DVI-D-1" = {
          mode = "1440x900@74.98Hz";
          position = "1024 0";
          scale = "1";
          bg = "/etc/nixos/wallpapers/wallpapers.jpg fill";
        };
        "HDMI-A-1" = {
          mode = "1024x768@70.07Hz";
          position = "0 355";
          scale = "1";
          bg = "/etc/nixos/wallpapers/wallpapers.jpg fill";
        };
      };
      # Рабочие столы 1–5 закреплены за основным экраном, 6–10 — за вторым.
      workspaceOutputAssign = [
        { workspace = "1"; output = "DVI-D-1"; }
        { workspace = "2"; output = "DVI-D-1"; }
        { workspace = "3"; output = "DVI-D-1"; }
        { workspace = "4"; output = "DVI-D-1"; }
        { workspace = "5"; output = "DVI-D-1"; }
        { workspace = "6"; output = "HDMI-A-1"; }
        { workspace = "7"; output = "HDMI-A-1"; }
        { workspace = "8"; output = "HDMI-A-1"; }
        { workspace = "9"; output = "HDMI-A-1"; }
        { workspace = "10"; output = "HDMI-A-1"; }
      ];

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

      # Проброс окружения сессии в D-Bus нужен для корректной активации desktop-приложений.
      # Остальные команды автоматически запускаются при входе в Sway.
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
      # Палитра обновляется вручную командой Matugen.
      include ~/.config/sway/matugen-colors.conf
      for_window [app_id="kitty"] floating enable
      for_window [floating] border pixel 2

      corner_radius 0
      blur disable
      shadows disable

      # Складываем Vesktop и Spotify в scratchpad, чтобы они не мешали при входе.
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
