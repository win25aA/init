# Горячие клавиши i3 — перенос биндов Sway.
# Буквы повешены на коды клавиш (bindcode) — аналог --to-code из Sway:
# бинды продолжают работать при русской раскладке. Коды — стандартные X11-коды
# физических клавиш (evdev), сами буквы указаны в комментариях.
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

    # Бинды по кодам клавиш: физическая клавиша не зависит от раскладки us/ru.
    keycodebindings = {
      "Mod4+41" = "fullscreen toggle"; # f
      "Mod4+24" = "kill"; # q
      "Mod4+55" = "floating toggle"; # v
      "Mod4+58" = "exit"; # m
      "Mod4+38" = "exec kitty"; # a
      "Mod4+26" = "exec thunar"; # e
      "Mod4+25" = "exec firefox"; # w
      "Mod4+28" = "exec AyuGram"; # t
      "Mod4+39" = "exec steam"; # s
      # SwayNC показывал центр уведомлений; dunst умеет только вернуть последнее.
      "Mod4+52" = "exec ${pkgs.dunst}/bin/dunstctl history-pop"; # z
      "Mod4+Shift+54" = "reload"; # Shift+c
      # Показать/скрыть окна из scratchpad.
      "Mod4+40" = ''[class="^([Vv]esktop)$"] scratchpad show''; # d
      "Mod4+54" = ''[class="^([Ss]potify)$"] scratchpad show''; # c
      # Снимки сохраняются в Pictures с датой и временем в имени; Shift+s — весь
      # экран, Ctrl+s — область. Flameshot — X11-замена grimshot.
      "Mod4+Shift+39" = ''exec mkdir -p "$HOME/Pictures" && ${pkgs.flameshot}/bin/flameshot full -p "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png"''; # Shift+s
      "Mod4+Ctrl+39" = ''exec mkdir -p "$HOME/Pictures" && ${pkgs.flameshot}/bin/flameshot gui -p "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png"''; # Ctrl+s
    };
  };
}
