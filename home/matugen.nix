# Matugen: цвета из обоев
{ config, lib, pkgs, ... }:

let
  qtColors = "{{colors.on_background.default.hex}}, {{colors.surface.default.hex}}, #ffffff, #cacaca, #9f9f9f, #b8b8b8, {{colors.on_background.default.hex}}, #ffffff, {{colors.on_surface.default.hex}}, {{colors.background.default.hex}}, {{colors.background.default.hex}}, {{colors.shadow.default.hex}}, {{colors.primary_container.default.hex}}, {{colors.on_primary_container.default.hex}}, {{colors.secondary.default.hex}}, {{colors.primary.default.hex}}, {{colors.surface.default.hex}}, {{colors.scrim.default.hex}}, {{colors.surface.default.hex}}, {{colors.on_surface.default.hex}}, {{colors.secondary.default.hex}}";

  waybarColorsPath = "${config.xdg.configHome}/waybar/colors.css";
  waybarTemplatePath = "${config.xdg.configHome}/matugen/waybar-colors.css";
  # Первичная генерация не трогает другие шаблоны Matugen.
  waybarSeedConfig = pkgs.writeText "waybar-matugen-seed.toml" ''
    [config]
    image_mode = "dark"

    [templates.waybar]
    input_path = "${waybarTemplatePath}"
    output_path = "${waybarColorsPath}"
  '';

  fuzzelColorsPath = "${config.xdg.configHome}/fuzzel/colors.ini";
  fuzzelTemplatePath = "${config.xdg.configHome}/matugen/fuzzel-colors.ini";
  fuzzelSeedConfig = pkgs.writeText "fuzzel-matugen-seed.toml" ''
    [config]
    image_mode = "dark"

    [templates.fuzzel]
    input_path = "${fuzzelTemplatePath}"
    output_path = "${fuzzelColorsPath}"
  '';
in
lib.mkMerge [
  # Общие настройки
  {
    # mkBefore: секция [config] всегда первой в файле
    xdg.configFile."matugen/config.toml".text = lib.mkBefore ''
      [config]
      image_mode = "dark"
      source_color_index = 0
    '';
  }

  # Qt 5/6
  {
    xdg.configFile."matugen/config.toml".text = ''
      [templates.qtct]
      input_path = "${config.xdg.configHome}/matugen/qtct-colors.conf"
      output_path = "${config.xdg.configHome}/qt6ct/colors/matugen.conf"
    '';

    xdg.configFile."matugen/qtct-colors.conf".text = ''
      [ColorScheme]
      active_colors=${qtColors}
      inactive_colors=${qtColors}
      disabled_colors=${qtColors}
    '';
  }

  # SDDM
  {
    xdg.configFile."matugen/config.toml".text = ''
      [templates.sddm]
      input_path = "${config.xdg.configHome}/matugen/sddm-colors.conf"
      output_path = "~/.cache/matugen/sddm-colors.conf"
    '';

    xdg.configFile."matugen/sddm-colors.conf".text = ''
      [General]
      HeaderTextColor="{{colors.primary.default.hex}}"
      DateTextColor="{{colors.primary.default.hex}}"
      TimeTextColor="{{colors.primary.default.hex}}"
      FormBackgroundColor="{{colors.surface.default.hex}}"
      BackgroundColor="{{colors.surface.default.hex}}"
      DimBackgroundColor="{{colors.surface.default.hex}}"
      LoginFieldBackgroundColor="{{colors.surface_container_high.default.hex}}"
      PasswordFieldBackgroundColor="{{colors.surface_container_high.default.hex}}"
      LoginFieldTextColor="{{colors.on_surface.default.hex}}"
      PasswordFieldTextColor="{{colors.on_surface.default.hex}}"
      UserIconColor="{{colors.primary.default.hex}}"
      PasswordIconColor="{{colors.primary.default.hex}}"
      PlaceholderTextColor="{{colors.on_surface_variant.default.hex}}"
      WarningColor="{{colors.error.default.hex}}"
      LoginButtonTextColor="{{colors.on_primary.default.hex}}"
      LoginButtonBackgroundColor="{{colors.primary.default.hex}}"
      SystemButtonsIconsColor="{{colors.primary.default.hex}}"
      SessionButtonTextColor="{{colors.primary.default.hex}}"
      VirtualKeyboardButtonTextColor="{{colors.primary.default.hex}}"
      DropdownTextColor="{{colors.on_surface.default.hex}}"
      DropdownSelectedBackgroundColor="{{colors.primary_container.default.hex}}"
      DropdownBackgroundColor="{{colors.surface_container_high.default.hex}}"
      HighlightTextColor="{{colors.on_primary.default.hex}}"
      HighlightBackgroundColor="{{colors.primary.default.hex}}"
      HighlightBorderColor="{{colors.outline.default.hex}}"
      HoverUserIconColor="{{colors.secondary.default.hex}}"
      HoverPasswordIconColor="{{colors.secondary.default.hex}}"
      HoverSystemButtonsIconsColor="{{colors.secondary.default.hex}}"
      HoverSessionButtonTextColor="{{colors.secondary.default.hex}}"
      HoverVirtualKeyboardButtonTextColor="{{colors.secondary.default.hex}}"
    '';
  }

  # kitty
  {
    xdg.configFile."matugen/config.toml".text = ''
      [templates.kitty]
      input_path = "/home/winarowk/.config/matugen/kitty.conf"
      output_path = "~/.config/kitty/matugen-colors.conf"
    '';

    xdg.configFile."matugen/kitty.conf".text = ''
      foreground            {{colors.on_surface.default.hex}}
      selection_foreground  {{colors.surface.default.hex}}
      selection_background  {{colors.primary.default.hex}}
      cursor                {{colors.primary.default.hex}}
      cursor_text_color     {{colors.surface.default.hex}}

      color0  {{colors.surface.default.hex}}
      color1  {{colors.error.default.hex}}
      color2  {{colors.primary.default.hex}}
      color3  {{colors.secondary.default.hex}}
      color4  {{colors.tertiary.default.hex}}
      color5  {{colors.primary.default.hex}}
      color6  {{colors.secondary.default.hex}}
      color7  {{colors.on_surface.default.hex}}

      color8  {{colors.surface_variant.default.hex}}
      color9  {{colors.error.default.hex}}
      color10 {{colors.primary.default.hex}}
      color11 {{colors.secondary.default.hex}}
      color12 {{colors.tertiary.default.hex}}
      color13 {{colors.primary.default.hex}}
      color14 {{colors.secondary.default.hex}}
      color15 {{colors.on_surface.default.hex}}
    '';
  }

  # btop
  {
    xdg.configFile."matugen/config.toml".text = ''
      [templates.btop]
      input_path = "~/.config/matugen/btop-colors.theme"
      output_path = "~/.config/btop/themes/matugen.theme"
    '';

    xdg.configFile."matugen/btop-colors.theme".text = ''
      theme[main_bg]="{{colors.surface.default.hex}}"
      theme[main_fg]="{{colors.on_surface.default.hex}}"
      theme[title]="{{colors.primary.default.hex}}"
      theme[hi_fg]="{{colors.secondary.default.hex}}"
      theme[selected_bg]="{{colors.surface_variant.default.hex}}"
      theme[selected_fg]="{{colors.on_surface.default.hex}}"
      theme[inactive_fg]="{{colors.outline.default.hex}}"
      theme[graph_text]="{{colors.on_surface_variant.default.hex}}"
      theme[meter_bg]="{{colors.surface_container_highest.default.hex}}"
      theme[proc_misc]="{{colors.primary.default.hex}}"
      theme[cpu_box]="{{colors.primary.default.hex}}"
      theme[mem_box]="{{colors.secondary.default.hex}}"
      theme[net_box]="{{colors.tertiary.default.hex}}"
      theme[proc_box]="{{colors.error.default.hex}}"
      theme[div_line]="{{colors.outline_variant.default.hex}}"
      theme[temp_start]="{{colors.primary.default.hex}}"
      theme[temp_mid]="{{colors.secondary.default.hex}}"
      theme[temp_end]="{{colors.error.default.hex}}"
      theme[cpu_start]="{{colors.primary.default.hex}}"
      theme[cpu_mid]="{{colors.secondary.default.hex}}"
      theme[cpu_end]="{{colors.error.default.hex}}"
      theme[free_start]="{{colors.primary.default.hex}}"
      theme[free_mid]="{{colors.secondary.default.hex}}"
      theme[free_end]="{{colors.error.default.hex}}"
      theme[cached_start]="{{colors.tertiary.default.hex}}"
      theme[cached_mid]="{{colors.secondary.default.hex}}"
      theme[cached_end]="{{colors.primary.default.hex}}"
      theme[available_start]="{{colors.primary.default.hex}}"
      theme[available_mid]="{{colors.secondary.default.hex}}"
      theme[available_end]="{{colors.error.default.hex}}"
      theme[used_start]="{{colors.primary.default.hex}}"
      theme[used_mid]="{{colors.secondary.default.hex}}"
      theme[used_end]="{{colors.error.default.hex}}"
      theme[download_start]="{{colors.primary.default.hex}}"
      theme[download_mid]="{{colors.secondary.default.hex}}"
      theme[download_end]="{{colors.error.default.hex}}"
      theme[upload_start]="{{colors.primary.default.hex}}"
      theme[upload_mid]="{{colors.secondary.default.hex}}"
      theme[upload_end]="{{colors.error.default.hex}}"
      theme[process_start]="{{colors.primary.default.hex}}"
      theme[process_mid]="{{colors.secondary.default.hex}}"
      theme[process_end]="{{colors.error.default.hex}}"
    '';
  }

  # fish
  {
    xdg.configFile."matugen/config.toml".text = ''
      [templates.fish]
      input_path = "~/.config/matugen/fish-colors.fish"
      output_path = "~/.config/fish/matugen-colors.fish"
    '';

    xdg.configFile."matugen/fish-colors.fish".text = ''
      set -U fish_color_normal {{colors.on_surface.default.hex_stripped}}
      set -U fish_color_command {{colors.tertiary.default.hex_stripped}}
      set -U fish_color_param {{colors.on_surface_variant.default.hex_stripped}}
      set -U fish_color_quote {{colors.secondary.default.hex_stripped}}
      set -U fish_color_escape {{colors.secondary.default.hex_stripped}}
      set -U fish_color_autosuggestion {{colors.outline.default.hex_stripped}}
      set -U fish_color_error {{colors.error.default.hex_stripped}}
      set -U fish_color_comment {{colors.surface_variant.default.hex_stripped}}
      set -U fish_color_selection --background={{colors.surface_container_highest.default.hex_stripped}}
      set -U fish_color_search_match --background={{colors.surface_container_highest.default.hex_stripped}}
    '';
  }

  # GTK 3 и GTK 4
  {
    xdg.configFile."matugen/config.toml".text = ''
      [templates.gtk3]
      input_path = "~/.config/matugen/gtk-colors.css"
      output_path = "~/.config/gtk-3.0/matugen-colors.css"

      [templates.gtk4]
      input_path = "~/.config/matugen/gtk-colors.css"
      output_path = "~/.config/gtk-4.0/matugen-colors.css"
    '';

    xdg.configFile."matugen/gtk-colors.css".text = ''
      @define-color accent_color {{colors.primary.default.hex}};
      @define-color accent_bg_color {{colors.primary.default.hex}};
      @define-color accent_fg_color {{colors.on_primary.default.hex}};

      @define-color destructive_color {{colors.error.default.hex}};
      @define-color destructive_bg_color {{colors.error_container.default.hex}};
      @define-color destructive_fg_color {{colors.on_error_container.default.hex}};

      @define-color success_color {{colors.tertiary.default.hex}};
      @define-color success_bg_color {{colors.tertiary_container.default.hex}};
      @define-color success_fg_color {{colors.on_tertiary_container.default.hex}};

      @define-color warning_color {{colors.secondary.default.hex}};
      @define-color warning_bg_color {{colors.secondary_container.default.hex}};
      @define-color warning_fg_color {{colors.on_secondary_container.default.hex}};

      @define-color error_color {{colors.error.default.hex}};
      @define-color error_bg_color {{colors.error_container.default.hex}};
      @define-color error_fg_color {{colors.on_error_container.default.hex}};

      @define-color window_bg_color {{colors.surface.default.hex}};
      @define-color window_fg_color {{colors.on_surface.default.hex}};

      @define-color view_bg_color {{colors.surface.default.hex}};
      @define-color view_fg_color {{colors.on_surface.default.hex}};

      @define-color headerbar_bg_color {{colors.surface_container.default.hex}};
      @define-color headerbar_fg_color {{colors.on_surface.default.hex}};
      @define-color headerbar_border_color {{colors.outline_variant.default.hex}};
      @define-color headerbar_backdrop_color @window_bg_color;

      @define-color card_bg_color {{colors.surface_container.default.hex}};
      @define-color card_fg_color {{colors.on_surface.default.hex}};

      @define-color dialog_bg_color {{colors.surface_container_high.default.hex}};
      @define-color dialog_fg_color {{colors.on_surface.default.hex}};

      @define-color popover_bg_color {{colors.surface_container.default.hex}};
      @define-color popover_fg_color {{colors.on_surface.default.hex}};

      @define-color sidebar_bg_color {{colors.surface_container.default.hex}};
      @define-color sidebar_fg_color {{colors.on_surface.default.hex}};
      @define-color sidebar_backdrop_color @window_bg_color;

      @define-color thumbnail_bg_color {{colors.surface_container.default.hex}};
      @define-color thumbnail_fg_color {{colors.on_surface.default.hex}};
    '';
  }

  # mpv
  {
    xdg.configFile."matugen/config.toml".text = ''
      [templates.mpv]
      input_path = "~/.config/matugen/mpv-colors.conf"
      output_path = "~/.config/mpv/matugen-colors.conf"
    '';

    xdg.configFile."matugen/mpv-colors.conf".text = ''
      osd-color = "{{colors.primary.default.hex}}"
      osd-border-color = "{{colors.surface.default.hex}}"
    '';
    # Подключает эти цвета в mpv
    xdg.configFile."mpv/mpv.conf".text = ''
      include=~~/matugen-colors.conf
    '';
  }


  # Waybar: шаблон, цвета и первоначальная генерация.
  {
    # Тот же Matugen и та же палитра, что у остальных приложений.
    xdg.configFile."matugen/config.toml".text = ''
      [templates.waybar]
      input_path = "${waybarTemplatePath}"
      output_path = "${waybarColorsPath}"
      post_hook = "${pkgs.procps}/bin/pkill -u winarowk -USR2 -x '(waybar|[.]waybar-wrapped)' || true"
    '';
    xdg.configFile."matugen/waybar-colors.css".text = ''
      @define-color waybar_bg {{colors.surface_container.default.hex}};
      @define-color waybar_fg {{colors.on_surface.default.hex}};
    '';

    # Первый запуск: текущие обои основного монитора из Noctalia.
    # При следующих изменениях обоев существующий хук запускает общий Matugen.
    home.activation.seedWaybarColors = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      if [[ ! -v DRY_RUN && ! -s ${lib.escapeShellArg waybarColorsPath} ]]; then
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
          ${pkgs.matugen}/bin/matugen -c ${waybarSeedConfig} image "$wallpaper" --type scheme-content --source-color-index 0 || true
        fi
        if [[ ! -s ${lib.escapeShellArg waybarColorsPath} ]]; then
          echo "Не удалось получить палитру обоев для Waybar; используются временные цвета." >&2
          mkdir -p ${lib.escapeShellArg "${config.xdg.configHome}/waybar"}
          printf '%s\n' '@define-color waybar_bg #1c1b1f;' '@define-color waybar_fg #e6e1e5;' > ${lib.escapeShellArg waybarColorsPath}
        fi
      fi
    '';
  }

  # Fuzzel: шаблон, цвета и первоначальная генерация.
  {
    # Текущий хук Noctalia запускает Matugen при смене обоев.
    # Fuzzel читает обновлённый файл при следующем открытии.
    xdg.configFile."matugen/config.toml".text = ''
      [templates.fuzzel]
      input_path = "${fuzzelTemplatePath}"
      output_path = "${fuzzelColorsPath}"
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
      if [[ ! -v DRY_RUN && ! -s ${lib.escapeShellArg fuzzelColorsPath} ]]; then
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
          ${pkgs.matugen}/bin/matugen -c ${fuzzelSeedConfig} image "$wallpaper" --type scheme-content --source-color-index 0 || true
        fi
        if [[ ! -s ${lib.escapeShellArg fuzzelColorsPath} ]]; then
          echo "Не удалось получить палитру обоев для Fuzzel; используются временные цвета." >&2
          mkdir -p ${lib.escapeShellArg "${config.xdg.configHome}/fuzzel"}
          cat > ${lib.escapeShellArg fuzzelColorsPath} <<'COLORS'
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

]
