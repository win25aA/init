# Скриншоты для Hyprland и Sway: область или монитор в фокусе.
{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "screenshot";
      runtimeInputs = with pkgs; [ coreutils grim imagemagick jq slurp wl-clipboard ];
      text = ''
        mode="''${1:-region}"
        pictures_dir="$HOME/Pictures"
        mkdir -p "$pictures_dir"
        output="$pictures_dir/Screenshot_$(date +%Y%m%d_%H%M%S).png"

        case "$mode" in
          region)
            if ! geometry="$(slurp -b '#00000099' -c '#ffffff' -s '#00000000' -w 1 -f '%x,%y %wx%h')"; then
              exit 0
            fi
            # Дать композитору убрать слой slurp перед захватом кадра.
            sleep 0.15
            grim -g "$geometry" "$output"
            # Рамка slurp попадает в край захваченной области; обрезаем её.
            magick "$output" -shave 2x2 "$output.trimmed.png"
            mv -- "$output.trimmed.png" "$output"
            ;;
          full)
            if [[ -n ''${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
              monitor="$(hyprctl -j monitors | jq -r '.[] | select(.focused) | .name' | head -n1)"
            elif [[ -n ''${SWAYSOCK:-} ]]; then
              monitor="$(swaymsg -t get_outputs -r | jq -r '.[] | select(.focused) | .name' | head -n1)"
            else
              echo "Не удалось определить активный композитор (Hyprland или Sway)." >&2
              exit 1
            fi
            if [[ -z "$monitor" ]]; then
              echo "Не удалось определить монитор в фокусе." >&2
              exit 1
            fi
            grim -o "$monitor" "$output"
            ;;
          *)
            echo "Использование: screenshot [region|full]" >&2
            exit 2
            ;;
        esac

        wl-copy --type image/png < "$output"
      '';
    })
  ];
}
