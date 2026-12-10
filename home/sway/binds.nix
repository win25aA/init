# Горячие клавиши SwayFX и замороженный снимок для выбора области скриншота.
{ pkgs, ... }:

let
  # Mod4 — клавиша Super/Windows; общие наборы ниже генерируют бинды для рабочих столов 1–9.
  mod = "Mod4";
  digits = [ 1 2 3 4 5 6 7 8 9 ];

  # Super+цифра переключает рабочий стол; Super+Ctrl+цифра переносит туда окно.
  bindWorkspaces = builtins.listToAttrs (map (n: {
    name = "${mod}+${toString n}";
    value = "workspace number ${toString n}";
  }) digits);

  bindMove = builtins.listToAttrs (map (n: {
    name = "${mod}+Ctrl+${toString n}";
    value = "move container to workspace number ${toString n}; workspace number ${toString n}";
  }) digits);
in








{
  wayland.windowManager.sway.config.keybindings =
    bindWorkspaces
    // bindMove
    // {
      # Ноль соответствует рабочему столу 10, который не входит в список цифр 1–9 выше.
      "${mod}+0" = "workspace number 10";
      "${mod}+Ctrl+0" = "move container to workspace number 10; workspace number 10";

      "--whole-window ${mod}+button4" = "workspace next_on_output";
      "--whole-window ${mod}+button5" = "workspace prev_on_output";

      "${mod}+Left" = "focus left";
      "${mod}+Right" = "focus right";
      "${mod}+Up" = "focus up";
      "${mod}+Down" = "focus down";

      "--to-code ${mod}+f" = "fullscreen toggle";
      "--to-code ${mod}+q" = "kill";
      "--to-code ${mod}+v" = "floating toggle";
      "--to-code ${mod}+m" = "exit";
      "--to-code ${mod}+Shift+c" = "reload";

      "${mod}+space" = "exec wofi --show drun";
      "--to-code ${mod}+z" = "exec ${pkgs.swaynotificationcenter}/bin/swaync-client -t -sw";
      # Снимки сохраняются в Pictures с датой и временем в имени; Shift — весь экран, Ctrl — область.
      "--to-code ${mod}+Shift+s" = ''exec mkdir -p "$HOME/Pictures" && ${pkgs.sway-contrib.grimshot}/bin/grimshot savecopy output "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png"'';
      "--to-code ${mod}+Ctrl+s" = ''exec mkdir -p "$HOME/Pictures" && ${pkgs.sway-contrib.grimshot}/bin/grimshot savecopy area "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png"'';

      "--whole-window ${mod}+BTN_SIDE" = "exec playerctl previous";
      "--whole-window ${mod}+BTN_EXTRA" = "exec playerctl next";
      "--whole-window ${mod}+button2" = "exec playerctl play-pause";

      "--to-code ${mod}+a" = "exec kitty";
      "--to-code ${mod}+e" = "exec thunar";
      "--to-code ${mod}+w" = "exec firefox";
      "--to-code ${mod}+t" = "exec AyuGram";
      "--to-code ${mod}+s" = "exec steam";

      # Показать/скрыть окна из scratchpad.
      "--to-code ${mod}+d" = ''[app_id="^([Vv]esktop)$"] scratchpad show; [class="^([Vv]esktop)$"] scratchpad show'';
      "--to-code ${mod}+c" = ''[app_id="^([Ss]potify)$"] scratchpad show; [class="^([Ss]potify)$"] scratchpad show'';
    };
}
