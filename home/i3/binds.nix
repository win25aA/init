# Перенос горячих клавиш Sway на синтаксис i3.
{ pkgs, ... }:

let
  mod = "Mod4";
  digits = [ 1 2 3 4 5 6 7 8 9 ];

  bindWorkspaces = builtins.listToAttrs (map (n: {
    name = "${mod}+${toString n}";
    value = "workspace number ${toString n}";
  }) digits);

  bindMove = builtins.listToAttrs (map (n: {
    name = "${mod}+Ctrl+${toString n}";
    value = "move container to workspace number ${toString n}; workspace number ${toString n}";
  }) digits);

  screenshot = mode: ''exec --no-startup-id sh -c 'mkdir -p "$HOME/Pictures"; ${pkgs.flameshot}/bin/flameshot ${mode} --path "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png"' '';
in
{
  xsession.windowManager.i3.config.keybindings =
    bindWorkspaces
    // bindMove
    // {
      # Super+0 — рабочий стол 10.
      "${mod}+0" = "workspace number 10";
      "${mod}+Ctrl+0" = "move container to workspace number 10; workspace number 10";

      # Колесо мыши переключает рабочие столы, боковые кнопки управляют плеером.
      "--whole-window ${mod}+button4" = "workspace next_on_output";
      "--whole-window ${mod}+button5" = "workspace prev_on_output";
      "--whole-window ${mod}+button8" = "exec playerctl previous";
      "--whole-window ${mod}+button9" = "exec playerctl next";
      "--whole-window ${mod}+button2" = "exec playerctl play-pause";

      "${mod}+Left" = "focus left";
      "${mod}+Right" = "focus right";
      "${mod}+Up" = "focus up";
      "${mod}+Down" = "focus down";

      "${mod}+f" = "fullscreen toggle";
      "${mod}+q" = "kill";
      "${mod}+v" = "floating toggle";
      "${mod}+m" = "exit";
      "${mod}+Shift+c" = "reload";

      "${mod}+space" = "exec ${pkgs.rofi}/bin/rofi -show drun";
      "${mod}+z" = "exec ${pkgs.dunst}/bin/dunstctl history-pop";
      "${mod}+Shift+s" = screenshot "full";
      "${mod}+Ctrl+s" = screenshot "gui";

      "${mod}+a" = "exec kitty";
      "${mod}+e" = "exec thunar";
      "${mod}+w" = "exec firefox";
      "${mod}+t" = "exec AyuGram";
      "${mod}+s" = "exec steam";

      # Показать скрытые окна из scratchpad.
      "${mod}+d" = ''[class="^([Vv]esktop)$"] scratchpad show'';
      "${mod}+c" = ''[class="^([Ss]potify)$"] scratchpad show'';

      # Отключить стандартные сочетания i3, конфликтующие с текущими биндами Sway.
      "${mod}+Return" = null;
      "${mod}+Shift+q" = null;
      "${mod}+Shift+e" = null;
      "${mod}+Shift+space" = null;
      "${mod}+Shift+1" = null;
      "${mod}+Shift+2" = null;
      "${mod}+Shift+3" = null;
      "${mod}+Shift+4" = null;
      "${mod}+Shift+5" = null;
      "${mod}+Shift+6" = null;
      "${mod}+Shift+7" = null;
      "${mod}+Shift+8" = null;
      "${mod}+Shift+9" = null;
      "${mod}+Shift+0" = null;
    };
}
