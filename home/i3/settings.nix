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
        { workspace = "1"; output = "DVI-D-0"; }
        { workspace = "2"; output = "DVI-D-0"; }
        { workspace = "3"; output = "DVI-D-0"; }
        { workspace = "4"; output = "DVI-D-0"; }
        { workspace = "5"; output = "DVI-D-0"; }
        { workspace = "6"; output = "HDMI-0"; }
        { workspace = "7"; output = "HDMI-0"; }
        { workspace = "8"; output = "HDMI-0"; }
        { workspace = "9"; output = "HDMI-0"; }
        { workspace = "10"; output = "HDMI-0"; }
      ];

      # Окружение сессии (DISPLAY, XAUTHORITY и пр.) NixOS сам пробрасывает в
      # D-Bus и systemd до старта i3; здесь — только раскладка мониторов, обои
      # и приложения.
      startup = [
        {
          # Имена выходов — из `xrandr --query`: NVIDIA-драйвер называет их не
          # так, как sway/wlroots (там были DVI-D-1 и HDMI-A-1). Режимы и
          # частоты как в Sway (HDMI-0 умеет и 1920x1080, если понадобится).
          # always — применять снова при каждом reload: i3 перечитывает
          # конфиг после каждого nrs.
          command = "${pkgs.xrandr}/bin/xrandr --output DVI-D-0 --mode 1440x900 --rate 74.98 --pos 1024x0 --primary --output HDMI-0 --mode 1024x768 --rate 70.07 --pos 0x355";
          always = true;
          notification = false;
        }
        {
          # Обои: feh — X11-замена swaybg, режим fill как в Sway. always —
          # вслед за xrandr: смена режима стирает фон.
          command = "${pkgs.feh}/bin/feh --bg-fill ${wallpaper}";
          always = true;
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
