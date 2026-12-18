# Первичная генерация палитр Matugen для Sway, SwayNC, Waybar и Wofi.
{ config, lib, pkgs, ... }:

{
  # При активации проверяет, что палитры существуют и имеют ожидаемый формат;
  # если нет — генерирует их из текущих обоев или запасного wallpapers.jpg.
  home.activation.initSwayColors = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    sway_colors=${lib.escapeShellArg "${config.xdg.configHome}/sway/matugen-colors.conf"}
    swaync_colors=${lib.escapeShellArg "${config.xdg.configHome}/swaync/matugen.css"}
    waybar_colors=${lib.escapeShellArg "${config.xdg.configHome}/waybar/matugen.css"}
    wofi_colors=${lib.escapeShellArg "${config.xdg.configHome}/wofi/matugen.css"}
    if [ ! -e "$sway_colors" ] \
      || ! grep -q '^set \$matugen_background ' "$sway_colors" \
      || grep -q '^bar {' "$sway_colors" \
      || [ ! -s "$swaync_colors" ] \
      || [ ! -s "$waybar_colors" ] \
      || [ ! -s "$wofi_colors" ]; then
      wallpaper="$(cat "$HOME/.local/state/sway/wallpaper" 2>/dev/null || printf '%s' /etc/nixos/wallpapers/wallpapers.jpg)"
      ${pkgs.matugen}/bin/matugen image "$wallpaper" --type scheme-content --source-color-index 2
    fi
  '';
}
