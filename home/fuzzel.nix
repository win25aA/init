# Минималистичный лаунчер: без иконок, цвета из Matugen.
{ config, lib, pkgs, ... }:

let
  colorsPath = "${config.xdg.configHome}/fuzzel/colors.ini";
  templatePath = "${config.xdg.configHome}/matugen/fuzzel-colors.ini";
  seedConfig = pkgs.writeText "fuzzel-matugen-seed.toml" ''
    [config]
    image_mode = "dark"

    [templates.fuzzel]
    input_path = "${templatePath}"
    output_path = "${colorsPath}"
  '';
in
{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        include = colorsPath;
        font = "DejaVu Sans:size=12";
        terminal = "${pkgs.kitty}/bin/kitty -e";
        icons-enabled = "no";
        prompt = ">";
        placeholder = "Поиск приложений";
        lines = 7;
        width = 32;
        horizontal-pad = 18;
        vertical-pad = 12;
        inner-pad = 8;
        line-height = 24;
      };
      border = {
        width = 1;
        radius = 0;
        selection-radius = 0;
      };
    };
  };

  # Текущий хук Noctalia запускает Matugen при смене обоев.
  # Fuzzel читает обновлённый файл при следующем открытии.
  xdg.configFile."matugen/config.toml".text = ''
    [templates.fuzzel]
    input_path = "${templatePath}"
    output_path = "${colorsPath}"
  '';
  xdg.configFile."matugen/fuzzel-colors.ini".text = ''
    [colors]
    background={{colors.surface_container.default.hex_stripped}}ff
    text={{colors.on_surface.default.hex_stripped}}ff
    input={{colors.on_surface.default.hex_stripped}}ff
    prompt={{colors.primary.default.hex_stripped}}ff
    placeholder={{colors.on_surface_variant.default.hex_stripped}}ff
    match={{colors.primary.default.hex_stripped}}ff
    selection={{colors.primary_container.default.hex_stripped}}ff
    selection-text={{colors.on_primary_container.default.hex_stripped}}ff
    selection-match={{colors.on_primary_container.default.hex_stripped}}ff
    border={{colors.outline_variant.default.hex_stripped}}ff
  '';

  # Первоначальная палитра: только Fuzzel, без перезаписи других тем.
  home.activation.seedFuzzelColors = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    if [[ ! -v DRY_RUN && ! -s ${lib.escapeShellArg colorsPath} ]]; then
      wallpaper="$(${pkgs.python3}/bin/python3 - <<'PYTHON' || true
import os
import tomllib

try:
    with open(os.path.expanduser("${config.xdg.stateHome}/noctalia/settings.toml"), "rb") as f:
        cfg = tomllib.load(f).get("wallpaper", {})
    path = (cfg.get("monitors", {}).get("DVI-D-1", {}).get("path")
            or cfg.get("last", {}).get("path")
            or cfg.get("default", {}).get("path", ""))
    print(os.path.expanduser(path))
except (OSError, ValueError, TypeError):
    pass
PYTHON
      )"
      if [[ -n "$wallpaper" && -f "$wallpaper" ]]; then
        ${pkgs.matugen}/bin/matugen -c ${seedConfig} image "$wallpaper" --type scheme-content --source-color-index 0 || true
      fi
      if [[ ! -s ${lib.escapeShellArg colorsPath} ]]; then
        echo "Не удалось получить палитру обоев для Fuzzel; используются временные цвета." >&2
        mkdir -p ${lib.escapeShellArg "${config.xdg.configHome}/fuzzel"}
        cat > ${lib.escapeShellArg colorsPath} <<'COLORS'
[colors]
background=1c1b1fff
text=e6e1e5ff
input=e6e1e5ff
prompt=d0bcffff
placeholder=cac4d0ff
match=d0bcffff
selection=4f378bff
selection-text=eaddffff
selection-match=eaddffff
border=49454fff
COLORS
      fi
    fi
  '';
}
