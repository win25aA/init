# Горячие клавиши SwayFX.
{ pkgs, ... }:

let
  mod = "Mod4"; # Super / Windows

  # screenshot output — текущий монитор, screenshot area — выделенная область.
  screenshot = pkgs.writeShellApplication {
    name = "screenshot";
    runtimeInputs = [ pkgs.coreutils pkgs.sway-contrib.grimshot pkgs.wayfreeze ];
    text = ''
      mkdir -p "$HOME/Pictures"
      FILE="$HOME/Pictures/$(date +%Y%m%d-%H%M%S).png"

      if [ "$1" = "area" ]; then
        wayfreeze &
        FREEZE_PID=$!
        trap 'kill "$FREEZE_PID" 2>/dev/null' EXIT
        sleep 0.1
      fi

      grimshot savecopy "$1" "$FILE"
    '';
  };
in
{
  # --to-code привязывает бинд к физической клавише, поэтому работает и в русской раскладке.
  wayland.windowManager.sway.config.keybindings = {
    # Рабочие столы: Super+цифра — перейти (0 — это стол 10).
    "${mod}+1" = "workspace number 1";
    "${mod}+2" = "workspace number 2";
    "${mod}+3" = "workspace number 3";
    "${mod}+4" = "workspace number 4";
    "${mod}+5" = "workspace number 5";
    "${mod}+6" = "workspace number 6";
    "${mod}+7" = "workspace number 7";
    "${mod}+8" = "workspace number 8";
    "${mod}+9" = "workspace number 9";
    "${mod}+0" = "workspace number 10";

    # Super+Ctrl+цифра — перенести окно на стол и перейти следом.
    "${mod}+Ctrl+1" = "move container to workspace number 1; workspace number 1";
    "${mod}+Ctrl+2" = "move container to workspace number 2; workspace number 2";
    "${mod}+Ctrl+3" = "move container to workspace number 3; workspace number 3";
    "${mod}+Ctrl+4" = "move container to workspace number 4; workspace number 4";
    "${mod}+Ctrl+5" = "move container to workspace number 5; workspace number 5";
    "${mod}+Ctrl+6" = "move container to workspace number 6; workspace number 6";
    "${mod}+Ctrl+7" = "move container to workspace number 7; workspace number 7";
    "${mod}+Ctrl+8" = "move container to workspace number 8; workspace number 8";
    "${mod}+Ctrl+9" = "move container to workspace number 9; workspace number 9";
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

    # Скриншоты: в ~/Pictures и в буфер обмена.
    "--to-code ${mod}+Shift+s" = "exec ${screenshot}/bin/screenshot output";
    "--to-code ${mod}+Ctrl+s" = "exec ${screenshot}/bin/screenshot area";

    "--whole-window ${mod}+BTN_SIDE" = "exec playerctl previous";
    "--whole-window ${mod}+BTN_EXTRA" = "exec playerctl next";
    "--whole-window ${mod}+button2" = "exec playerctl play-pause";

    "--to-code ${mod}+a" = "exec kitty";
    "--to-code ${mod}+e" = "exec thunar";
    "--to-code ${mod}+w" = "exec qutebrowser";
    "--to-code ${mod}+t" = "exec AyuGram";
    "--to-code ${mod}+s" = "exec steam";

    # Показать/скрыть окна из scratchpad.
    "--to-code ${mod}+d" = ''[app_id="^([Vv]esktop)$"] scratchpad show; [class="^([Vv]esktop)$"] scratchpad show'';
    "--to-code ${mod}+c" = ''[app_id="^([Ss]potify)$"] scratchpad show; [class="^([Ss]potify)$"] scratchpad show'';
  };
}
