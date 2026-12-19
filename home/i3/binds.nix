# Горячие клавиши i3 — перенос биндов Sway.
# Буквы повешены на коды клавиш (bindcode) — аналог --to-code из Sway:
# бинды продолжают работать при русской раскладке.
{ pkgs, ... }:

let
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

  # Стандартные X11-коды клавиш (evdev) — не зависят от раскладки.
  keycodes = {
    q = 24; w = 25; e = 26; t = 28;
    a = 38; s = 39; d = 40; f = 41;
    z = 52; c = 54; v = 55; m = 58;
  };

  # Снимки сохраняются в Pictures с датой и временем в имени; Shift — весь экран,
  # Ctrl — область. Flameshot — X11-замена grimshot.
  screenshot = mode: ''exec mkdir -p "$HOME/Pictures" && ${pkgs.flameshot}/bin/flameshot ${mode} -p "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png"'';

  # Бинд по физической клавише: код не меняется при переключении us/ru.
  bindByKey = map ({ key, mods ? "", action }: {
    name = "${mod}${mods}+${toString keycodes.${key}}";
    value = action;
  });
in
{
  xsession.windowManager.i3.config = {
    keybindings = bindWorkspaces // bindMove // {
      # Ноль соответствует рабочему столу 10, который не входит в цифры 1–9 выше.
      "${mod}+0" = "workspace number 10";
      "${mod}+Ctrl+0" = "move container to workspace number 10; workspace number 10";

      # Колесо мыши над окном переключает рабочие столы того же монитора.
      "--whole-window ${mod}+button4" = "workspace next_on_output";
      "--whole-window ${mod}+button5" = "workspace prev_on_output";

      "${mod}+Left" = "focus left";
      "${mod}+Right" = "focus right";
      "${mod}+Up" = "focus up";
      "${mod}+Down" = "focus down";

      "${mod}+space" = "exec ${pkgs.rofi}/bin/rofi -show drun";

      # Боковые кнопки мыши управляют плеером (BTN_SIDE/BTN_EXTRA из Sway —
      # это button8/button9 в X11), средняя — пауза.
      "--whole-window ${mod}+button8" = "exec playerctl previous";
      "--whole-window ${mod}+button9" = "exec playerctl next";
      "--whole-window ${mod}+button2" = "exec playerctl play-pause";
    };

    keycodebindings = builtins.listToAttrs (bindByKey [
      { key = "f"; action = "fullscreen toggle"; }
      { key = "q"; action = "kill"; }
      { key = "v"; action = "floating toggle"; }
      { key = "m"; action = "exit"; }
      { key = "a"; action = "exec kitty"; }
      { key = "e"; action = "exec thunar"; }
      { key = "w"; action = "exec firefox"; }
      { key = "t"; action = "exec AyuGram"; }
      { key = "s"; action = "exec steam"; }
      { key = "s"; mods = "+Shift"; action = screenshot "full"; }
      { key = "s"; mods = "+Ctrl"; action = screenshot "gui"; }
      # SwayNC показывал центр уведомлений; dunst умеет только вернуть последнее.
      { key = "z"; action = "exec ${pkgs.dunst}/bin/dunstctl history-pop"; }
      { key = "c"; mods = "+Shift"; action = "reload"; }
      # Показать/скрыть окна из scratchpad.
      { key = "d"; action = ''[class="^([Vv]esktop)$"] scratchpad show''; }
      { key = "c"; action = ''[class="^([Ss]potify)$"] scratchpad show''; }
    ]);
  };
}
