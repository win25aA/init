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
      text = text.replace(old, 'if len(self.cf.installed_backends) == 1 and self.cf.backend != "none":')

      # Отдельный заголовок позволяет применить правило только к нашему пикеру.
      old = 'super().__init__(title="Waypaper")'
      assert text.count(old) == 1
      text = text.replace(old, 'super().__init__(title="Wallpaper Picker" if os.environ.get("NOCTALIA_WAYPAPER_PICKER") == "1" else "Waypaper")')
      old = 'self.set_default_size(820, 600)'
      assert text.count(old) == 1
      text = text.replace(old, 'self.set_default_size(760, 480) if os.environ.get("NOCTALIA_WAYPAPER_PICKER") == "1" else self.set_default_size(820, 600)')

      # Закрывать после сохранения и запуска смены, как мышью, так и Enter.
      old = '        self.cf.attribute_selected_wallpaper()\n        self.cf.save()'
      assert text.count(old) == 2
      text = text.replace(old, old + '\n        if os.environ.get("NOCTALIA_WAYPAPER_PICKER") == "1":\n            self.hide()\n            Gtk.main_quit()')

      # Скрыть элементы zen до показа, а не ждать построения превью.
      old = '        self.show_all()\n\n\n    def create_options_menu'
      assert text.count(old) == 1
      text = text.replace(old, '        self.show_all()\n        self.toggle_zen_mode()\n\n\n    def create_options_menu')
      old = '        self.show_all()\n        Gtk.main()'
      assert text.count(old) == 1
      text = text.replace(old, '        self.show_all()\n        self.toggle_zen_mode()\n        Gtk.main()')
      app.write_text(text)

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
    export NOCTALIA_WAYPAPER_PICKER=1
    exec ${waypaper}/bin/waypaper --config-file "$config_file" --backend none
  '';
in
{
  home.packages = [ waypaper applyWallpaper wallpaperPicker ];
}
