# Основные настройки i3: мониторы, рабочие столы, оформление и автозапуск.
{ pkgs, ... }:

let
  wallpaper = "/etc/nixos/wallpapers/wallpapers.jpg";
in
{
  xsession.windowManager.i3 = {
    enable = true;
    package = pkgs.i3;

    config = {
      modifier = "Mod4";
      terminal = "kitty";
      menu = "${pkgs.rofi}/bin/rofi -show drun";
      # Панель — Polybar (запуск в appearance.nix), встроенная i3bar отключена.
      bars = [ ];

      # Как в Sway: рамки 2px без заголовков, зазоры 5/10, без циклического фокуса.
      window = {
        border = 2;
        titlebar = false;
      };
      floating = {
        modifier = "Mod4";
        border = 2;
        titlebar = false;
      };
      gaps = {
        inner = 5;
        outer = 10;
      };
      focus.wrapping = "no";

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

      # Окружение сессии (DISPLAY, XAUTHORITY и пр.) NixOS сам пробрасывает в
      # D-Bus и systemd до старта i3; здесь — только раскладка мониторов, обои
      # и приложения.
      startup = [
        {
          # ВАЖНО: имена выходов X11 отличаются от sway/wlroots — NVIDIA-драйвер
          # называет выходы иначе, чем swaymsg в Wayland. Точные имена покажет
          # `xrandr --query` уже в i3-сессии; если не совпадут — поправь здесь
          # (и у панелей в appearance.nix). Режимы — без частоты: xrandr сам
          # выберет максимальную. Позиции — в формате X11 («XxY»).
          command = "${pkgs.xrandr}/bin/xrandr --output DVI-D-1 --mode 1440x900 --pos 1024x0 --primary --output HDMI-A-1 --mode 1024x768 --pos 0x355";
          notification = false;
        }
        {
          # Обои: feh — X11-замена swaybg, режим fill как в Sway.
          command = "${pkgs.feh}/bin/feh --bg-fill ${wallpaper}";
          notification = false;
        }
        { command = "dunst"; notification = false; }
        { command = "gsr-ui"; notification = false; }
        { command = "AmneziaVPN"; notification = false; }
        { command = "vesktop"; notification = false; }
        { command = "steam -silent"; notification = false; }
        { command = "spotify"; notification = false; }
      ];

      # Правила окон из Sway; в X11 у окна есть только class (app_id нет).
      # class — «имя приложения», как его видит X11; посмотреть для любого
      # окна: `xprop WM_CLASS` и кликнуть по окну.
      window.commands = [
        { criteria.class = "kitty"; command = "floating enable"; }
        { criteria.class = "^([Vv]esktop)$"; command = "move scratchpad"; }
        { criteria.class = "^([Ss]potify)$"; command = "move scratchpad"; }
        # Плавающим окнам — рамка 2px без заголовка, как в Sway.
        { criteria.floating = true; command = "border pixel 2"; }
      ];
    };

    extraConfig = ''
      # Палитра обновляется вручную командой Matugen (шаблон i3 в matugen.nix).
      # До первого запуска Matugen файла нет — i3 молча пропустит include.
      include ~/.config/i3/matugen-colors.conf
    '';
  };
}
