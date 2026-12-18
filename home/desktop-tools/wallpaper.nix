# Смена обоев, генерация цветов Matugen и запуск swaybg.
{ pkgs, ... }:

let
  # Сценарий циклически выбирает изображение из /etc/nixos/wallpapers, обновляет цвета и фон.
  wallpaperCycle = pkgs.writeShellScriptBin "sway-wallpaper-cycle" ''
    set -euo pipefail

    wallpaper_dir=/etc/nixos/wallpapers
    state_file="''${XDG_STATE_HOME:-$HOME/.local/state}/sway/wallpaper"
    mkdir -p "$(dirname "$state_file")"

    mapfile -d $'\0' wallpapers < <(
      find "$wallpaper_dir" -maxdepth 1 -type f ! -name '.*' \
        \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) \
        -print0 | sort -z
    )

    ((''${#wallpapers[@]} > 0)) || exit 1

    # Путь текущих обоев хранится в состоянии пользователя; при первом запуске берётся wallpapers.jpg.
    current="$(cat "$state_file" 2>/dev/null || printf '%s' "$wallpaper_dir/wallpapers.jpg")"
    if [[ "''${1:-}" == --init ]]; then
      next="''${wallpapers[0]}"
      for wallpaper in "''${wallpapers[@]}"; do
        if [[ "$wallpaper" == "$current" ]]; then
          next="$current"
          break
        fi
      done
    else
      next_index=0
      for i in "''${!wallpapers[@]}"; do
        if [[ "''${wallpapers[$i]}" == "$current" ]]; then
          next_index=$(((i + 1) % ''${#wallpapers[@]}))
          break
        fi
      done
      next="''${wallpapers[$next_index]}"
    fi

    # Предпочтительный цветовой источник — индекс 2; если он недоступен, попробовать индекс 0.
    if ! matugen image "$next" --type scheme-content --source-color-index 2; then
      matugen image "$next" --type scheme-content --source-color-index 0
    fi
    # Копии в /var/lib доступны SDDM до входа пользователя в графическую сессию.
    install -m 644 -- "$HOME/.cache/matugen/sddm-colors.conf" /var/lib/sddm-wallpaper/colors.conf
    install -m 644 -- "$next" /var/lib/sddm-wallpaper/wallpaper
    printf '%s\n' "$next" > "$state_file"

    pkill -x swaybg 2>/dev/null || true
    swaybg -i "$next" -m fill >/dev/null 2>&1 &
    swaymsg reload
  '';
in
{
  wayland.windowManager.sway.config = {
    startup = [
      { command = "${wallpaperCycle}/bin/sway-wallpaper-cycle --init"; }
    ];

    keybindings."--to-code Mod4+Shift+w" =
      "exec ${wallpaperCycle}/bin/sway-wallpaper-cycle";
  };
}
