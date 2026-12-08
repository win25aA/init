# Личные настройки пользователя winarowk (Home Manager).
{ pkgs, ... }:

{
  imports = [
    ./hyprland # Hyprland: settings.lua, binds.lua, animations.lua
    ./sway.nix # SwayFX
    ./noctalia # Оболочка Noctalia (пока без её бара)
    ./waybar.nix # Часы и трей в углах основного монитора
    ./fuzzel.nix # Лаунчер приложений без иконок
    ./wallpaper.nix # Минималистичный выбор обоев
    ./terminal.nix # kitty, fastfetch, btop
    ./fish.nix # Fish, PATH и npm
    ./fish-commands.nix
    ./theming.nix # GTK/Qt и курсор
    ./matugen.nix # Цвета из обоев для всех программ
  ];

  # Версия совместимости Home Manager. Не менять просто ради обновления пакетов.
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  # Снимки области/экрана без привязки к оболочке рабочего стола.
  home.packages = [
    (pkgs.writeShellApplication {
      name = "screenshot";
      runtimeInputs = with pkgs; [ coreutils grim slurp wl-clipboard ];
      text = ''
        mode="''${1:-region}"
        pictures_dir="$HOME/Pictures"
        mkdir -p "$pictures_dir"
        output="$pictures_dir/Screenshot_$(date +%Y%m%d_%H%M%S).png"

        case "$mode" in
          region)
            if ! geometry="$(slurp -d -b '#00000099' -c '#e8e8e8' -s '#ffffff1a' -w 1 -F sans-serif -f '%x,%y %wx%h')"; then
              exit 0
            fi
            grim -g "$geometry" "$output"
            ;;
          full)
            grim "$output"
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
