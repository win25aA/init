# Горячие клавиши i3 — перенос биндов Sway.
# Mod4 — клавиша Super/Windows. Буквенные бинды повешены на коды клавиш
# (bindcode) — аналог --to-code из Sway: код физической клавиши не зависит от
# раскладки, поэтому бинды работают и в us, и в ru. Код новой клавиши можно
# посмотреть через `xev`: нажми клавишу и найди в выводе «keycode NN».
{ pkgs, ... }:

{
  xsession.windowManager.i3.config = {
    # Super+цифра — переключить рабочий стол (0 — это десятый).
    # Super+Ctrl+цифра — перенести окно на рабочий стол и переключиться на него.
    keybindings = {
      "Mod4+1" = "workspace number 1";
      "Mod4+2" = "workspace number 2";
      "Mod4+3" = "workspace number 3";
      "Mod4+4" = "workspace number 4";
      "Mod4+5" = "workspace number 5";
      "Mod4+6" = "workspace number 6";
      "Mod4+7" = "workspace number 7";
      "Mod4+8" = "workspace number 8";
      "Mod4+9" = "workspace number 9";
      "Mod4+0" = "workspace number 10";

      "Mod4+Ctrl+1" = "move container to workspace number 1; workspace number 1";
      "Mod4+Ctrl+2" = "move container to workspace number 2; workspace number 2";
      "Mod4+Ctrl+3" = "move container to workspace number 3; workspace number 3";
      "Mod4+Ctrl+4" = "move container to workspace number 4; workspace number 4";
      "Mod4+Ctrl+5" = "move container to workspace number 5; workspace number 5";
      "Mod4+Ctrl+6" = "move container to workspace number 6; workspace number 6";
      "Mod4+Ctrl+7" = "move container to workspace number 7; workspace number 7";
      "Mod4+Ctrl+8" = "move container to workspace number 8; workspace number 8";
      "Mod4+Ctrl+9" = "move container to workspace number 9; workspace number 9";
      "Mod4+Ctrl+0" = "move container to workspace number 10; workspace number 10";

      # Колесо мыши над окном переключает рабочие столы того же монитора.
      "--whole-window Mod4+button4" = "workspace next_on_output";
      "--whole-window Mod4+button5" = "workspace prev_on_output";

      "Mod4+Left" = "focus left";
      "Mod4+Right" = "focus right";
      "Mod4+Up" = "focus up";
      "Mod4+Down" = "focus down";

      "Mod4+space" = "exec ${pkgs.rofi}/bin/rofi -show drun";

      # Боковые кнопки мыши управляют плеером (BTN_SIDE/BTN_EXTRA из Sway —
      # это button8/button9 в X11), средняя — пауза.
      "--whole-window Mod4+button8" = "exec playerctl previous";
      "--whole-window Mod4+button9" = "exec playerctl next";
      "--whole-window Mod4+button2" = "exec playerctl play-pause";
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
