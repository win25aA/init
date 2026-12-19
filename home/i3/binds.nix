# Горячие клавиши i3 — перенос биндов Sway.
# Mod4 — клавиша Super/Windows. Бинды по буквам работают при любой раскладке:
# i3 переводит букву в код физической клавиши по первой раскладке (us, см.
# layout = "us,ru" в system/base.nix) и активирует во всех раскладках —
# аналог --to-code из Sway здесь не нужен.
{ pkgs, ... }:

{
  xsession.windowManager.i3.config.keybindings = {
    # Super+цифра — переключить рабочий стол (0 — это десятый).
    # Super+Ctrl+цифра — перенести окно на рабочий стол и переключиться на него.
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

    "Mod4+f" = "fullscreen toggle";
    "Mod4+q" = "kill";
    "Mod4+v" = "floating toggle";
    "Mod4+m" = "exit";
    "Mod4+Shift+c" = "reload";

    "Mod4+Left" = "focus left";
    "Mod4+Right" = "focus right";
    "Mod4+Up" = "focus up";
    "Mod4+Down" = "focus down";

    "Mod4+a" = "exec kitty";
    "Mod4+e" = "exec thunar";
    "Mod4+w" = "exec firefox";
    "Mod4+t" = "exec AyuGram";
    "Mod4+s" = "exec steam";

    "Mod4+space" = "exec ${pkgs.rofi}/bin/rofi -show drun";
    # SwayNC показывал центр уведомлений; dunst умеет только вернуть последнее.
    "Mod4+z" = "exec ${pkgs.dunst}/bin/dunstctl history-pop";

    # Показать/скрыть окна из scratchpad.
    "Mod4+d" = ''[class="^([Vv]esktop)$"] scratchpad show'';
    "Mod4+c" = ''[class="^([Ss]potify)$"] scratchpad show'';

    # Снимки сохраняются в Pictures с датой и временем в имени; Shift+s — весь
    # экран, Ctrl+s — область. Flameshot — X11-замена grimshot. «screen» без -n
    # снимает только экран с курсором (в i3 он же в фокусе), а «screen -e» —
    # интерактивный выбор области в его пределах, без диалога выбора
    # мониторов, который показывает «gui» при двух экранах. После снятия
    # возвращаем корневому окну стрелку: всплывающие окна (dunst, меню трея)
    # наследуют курсор от root, и над ними остаётся значок «загрузки».
    # Цепочка только через &&: «;» в строке exec i3 считает разделителем
    # своих команд и бинд падает с ошибкой.
    "Mod4+Shift+s" = ''exec mkdir -p "$HOME/Pictures" && ${pkgs.flameshot}/bin/flameshot screen -p "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png" && ${pkgs.xorg.xsetroot}/bin/xsetroot -cursor_name left_ptr'';
    "Mod4+Ctrl+s" = ''exec mkdir -p "$HOME/Pictures" && ${pkgs.flameshot}/bin/flameshot screen -e -p "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png" && ${pkgs.xorg.xsetroot}/bin/xsetroot -cursor_name left_ptr'';

    # Колесо мыши над окном переключает рабочие столы того же монитора.
    "--whole-window Mod4+button4" = "workspace next_on_output";
    "--whole-window Mod4+button5" = "workspace prev_on_output";

    # Боковые кнопки мыши управляют плеером (BTN_SIDE/BTN_EXTRA из Sway —
    # это button8/button9 в X11), средняя — пауза.
    "--whole-window Mod4+button8" = "exec playerctl previous";
    "--whole-window Mod4+button9" = "exec playerctl next";
    "--whole-window Mod4+button2" = "exec playerctl play-pause";
  };
}
