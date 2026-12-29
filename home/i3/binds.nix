# Горячие клавиши i3.
{ pkgs, ... }:

{
  xsession.windowManager.i3.config.keybindings = {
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

    # Лаунчер, история буфера обмена и последнее уведомление.
    "Mod4+space" = "exec ${pkgs.rofi}/bin/rofi -show drun";
    "Mod4+Shift+v" = "exec env CM_LAUNCHER=rofi ${pkgs.clipmenu}/bin/clipmenu";
    "Mod4+z" = "exec ${pkgs.dunst}/bin/dunstctl history-pop";

    "Mod4+d" = ''[class="^([Vv]esktop)$"] scratchpad show'';
    "Mod4+c" = ''[class="^([Ss]potify)$"] scratchpad show'';

    # Скриншоты: Shift+s — экран с курсором, Ctrl+s — область; файл и буфер обмена.
    "Mod4+Shift+s" = ''exec mkdir -p "$HOME/Pictures" && ${pkgs.flameshot}/bin/flameshot screen -c -p "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png" && ${pkgs.xsetroot}/bin/xsetroot -cursor_name left_ptr'';
    "Mod4+Ctrl+s" = ''exec mkdir -p "$HOME/Pictures" && ${pkgs.flameshot}/bin/flameshot gui -c -p "$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png" && ${pkgs.xsetroot}/bin/xsetroot -cursor_name left_ptr'';

    "--whole-window Mod4+button4" = "workspace next_on_output";
    "--whole-window Mod4+button5" = "workspace prev_on_output";
    "--whole-window Mod4+button8" = "exec playerctl previous";
    "--whole-window Mod4+button9" = "exec playerctl next";
    "--whole-window Mod4+button2" = "exec playerctl play-pause";
  };
}
