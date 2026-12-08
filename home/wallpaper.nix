# Waypaper только выбирает картинки; Noctalia пока показывает обои и запускает Matugen.
{ config, lib, pkgs, ... }:

let
  # В upstream Waypaper "none" — штатный backend, но GUI ошибочно требует
  # хотя бы один другой. Ещё безопасно экранируем имена файлов в post_command.
  waypaper = pkgs.waypaper.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      ${pkgs.python3}/bin/python3 - <<'PY'
      from pathlib import Path

      app = Path("waypaper/app.py")
      text = app.read_text()
      old = 'if len(self.cf.installed_backends) == 1:'
      assert text.count(old) == 1
      app.write_text(text.replace(old, 'if len(self.cf.installed_backends) == 1 and self.cf.backend != "none":'))

      changer = Path("waypaper/changer.py")
      text = changer.read_text()
      text = text.replace('import subprocess\n', 'import subprocess\nimport re\nimport shlex\n', 1)
      old = ('            modified_image_path = str(image_path).replace(" ", "\\\\ ")\n'
             '            post_command = cf.post_command.replace("$wallpaper", modified_image_path)\n'
             '            post_command = post_command.replace("$monitor", monitor)')
      new = ('            values = {"wallpaper": str(image_path), "monitor": monitor}\n'
             '            post_command = re.sub(r"\\$(wallpaper|monitor)", lambda m: shlex.quote(values[m.group(1)]), cf.post_command)')
      assert text.count(old) == 1
      changer.write_text(text.replace(old, new))

      # Имена файлов с % не должны ломать сохранение через ConfigParser.
      config = Path("waypaper/config.py")
      text = config.read_text()
      assert text.count('configparser.ConfigParser()') == 4
      config.write_text(text.replace('configparser.ConfigParser()', 'configparser.ConfigParser(interpolation=None)'))
      PY
    '';
  });

  applyWallpaper = pkgs.writeShellScriptBin "noctalia-waypaper-set" ''
    set -eu
    monitor="$1"
    wallpaper="$2"
    if [ "$monitor" = All ]; then
      result="$(noctalia msg wallpaper-set "$wallpaper")" || result="Noctalia не отвечает"
    else
      result="$(noctalia msg wallpaper-set "$monitor" "$wallpaper")" || result="Noctalia не отвечает"
    fi
    case "$result" in
      ok*) ;;
      *) ${pkgs.libnotify}/bin/notify-send "Не удалось сменить обои" "$result" || true; exit 1 ;;
    esac
  '';

  wallpaperPicker = pkgs.writeShellScriptBin "wallpapers" ''
    set -eu
    config_dir=${lib.escapeShellArg "${config.xdg.configHome}/waypaper"}
    config_file="$config_dir/noctalia.ini"
    mkdir -p "$config_dir"
    # Отдельный изменяемый файл: Waypaper сам записывает выбор и настройки.
    # Существующие конфиги пользователя не трогаем.
    if [ ! -e "$config_file" ]; then
      if ! (set -C; cat > "$config_file" <<'CONFIG'
    [Settings]
    folder = /etc/nixos/wallpapers
    backend = none
    monitors = All
    wallpaper =
    zen_mode = True
    number_of_columns = 3
    use_xdg_state = False
    post_command = noctalia-waypaper-set $monitor $wallpaper
    CONFIG
      ); then
        [ -f "$config_file" ] || { echo "Не удалось создать настройки Waypaper" >&2; exit 1; }
      fi
    fi
    exec ${waypaper}/bin/waypaper --config-file "$config_file" --backend none
  '';
in
{
  home.packages = [ waypaper applyWallpaper wallpaperPicker ];
}
