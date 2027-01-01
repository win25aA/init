{ pkgs, ... }:

{
  # i3lock-color: цвета берутся из ~/.config/i3/lock-colors.conf,
  # который генерирует matugen (шаблон в home/matugen.nix).
  home.packages = [ pkgs.i3lock-color ];

  xdg.configFile."i3/lock.sh" = {
    executable = true;
    text = ''
      #!/bin/sh

      # Цвета по умолчанию на случай, если matugen ещё не запускался.
      lock_background="151311ff"
      lock_surface="151311e6"
      lock_outline="4c463dff"
      lock_primary="d7c4a9ff"
      lock_error="ffb4abff"
      lock_foreground="e7e1deff"

      colors="$HOME/.config/i3/lock-colors.conf"
      if [ -r "$colors" ]; then
        . "$colors"
      fi

      exec ${pkgs.i3lock-color}/bin/i3lock-color \
        --nofork \
        --color="$lock_background" \
        --inside-color="$lock_surface" \
        --ring-color="$lock_outline" \
        --line-color="$lock_outline" \
        --keyhl-color="$lock_primary" \
        --bshl-color="$lock_error" \
        --separator-color="$lock_background" \
        --insidever-color="$lock_surface" \
        --ringver-color="$lock_primary" \
        --verif-color="$lock_primary" \
        --insidewrong-color="$lock_surface" \
        --ringwrong-color="$lock_error" \
        --wrong-color="$lock_error" \
        --time-color="$lock_primary" \
        --date-color="$lock_foreground" \
        --layout-color="$lock_foreground" \
        --clock \
        --indicator \
        --radius=100 \
        --ring-width=8 \
        --time-str="%H:%M" \
        --date-str="%d.%m.%Y" \
        --keylayout 0
    '';
  };
}
