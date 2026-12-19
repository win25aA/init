# Основные настройки i3: мониторы, рабочие столы, оформление и автозапуск.
{ lib, pkgs, ... }:

let
  # Описание мониторов — в monitors.nix; из него же собирается команда xrandr.
  monitors = import ./monitors.nix;

  xrandrArgs = lib.concatMapStrings (m:
    " --output ${m.name} --mode ${m.mode} --pos ${m.position}"
    + lib.optionalString m.primary " --primary"
  ) monitors;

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
      workspaceOutputAssign = lib.concatMap (m:
        map (n: { workspace = toString n; output = m.name; }) m.workspaces
      ) monitors;

      # Окружение сессии (DISPLAY, XAUTHORITY и пр.) NixOS сам пробрасывает в
      # D-Bus и systemd до старта i3 (windowManager.i3.updateSessionEnvironment);
      # здесь — только раскладка мониторов, обои и приложения.
      startup = [
        {
          command = "${pkgs.xrandr}/bin/xrandr${xrandrArgs}";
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
