# Matugen: настройки, шаблоны и генерация цветов из фиксированных обоев.
{ config, lib, pkgs, ... }:

let
  qtColors = "{{colors.on_background.default.hex}}, {{colors.surface.default.hex}}, #ffffff, #cacaca, #9f9f9f, #b8b8b8, {{colors.on_background.default.hex}}, #ffffff, {{colors.on_surface.default.hex}}, {{colors.background.default.hex}}, {{colors.background.default.hex}}, {{colors.shadow.default.hex}}, {{colors.primary_container.default.hex}}, {{colors.on_primary_container.default.hex}}, {{colors.secondary.default.hex}}, {{colors.primary.default.hex}}, {{colors.surface.default.hex}}, {{colors.scrim.default.hex}}, {{colors.surface.default.hex}}, {{colors.on_surface.default.hex}}, {{colors.secondary.default.hex}}";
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

  # Генерация всех шаблонов Matugen при первой активации или если палитра отсутствует.
  {
    home.activation.initDesktopColors = config.lib.dag.entryAfter [ "writeBoundary" ] ''
      sway_colors=${lib.escapeShellArg "${config.xdg.configHome}/sway/matugen-colors.conf"}
      i3_colors=${lib.escapeShellArg "${config.xdg.configHome}/i3/matugen-colors.conf"}
      swaync_colors=${lib.escapeShellArg "${config.xdg.configHome}/swaync/matugen.css"}
      waybar_colors=${lib.escapeShellArg "${config.xdg.configHome}/waybar/matugen.css"}
      wofi_colors=${lib.escapeShellArg "${config.xdg.configHome}/wofi/matugen.css"}
      rofi_colors=${lib.escapeShellArg "${config.xdg.configHome}/rofi/matugen.rasi"}
      dunst_colors=${lib.escapeShellArg "${config.xdg.configHome}/dunst/dunstrc"}
      if [ ! -e "$sway_colors" ] || ! grep -q '^set \$matugen_background ' "$sway_colors" || grep -q '^bar {' "$sway_colors" || [ ! -s "$i3_colors" ] || [ ! -s "$swaync_colors" ] || [ ! -s "$waybar_colors" ] || [ ! -s "$wofi_colors" ] || [ ! -s "$rofi_colors" ] || [ ! -s "$dunst_colors" ]; then
        ${pkgs.matugen}/bin/matugen image /etc/nixos/wallpapers/wallpapers.jpg --type scheme-content --source-color-index 2
      fi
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
      background            {{colors.background.default.hex}}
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

  {
    xdg.configFile."matugen/config.toml".text = ''
      [templates.sway]
      input_path = "${config.xdg.configHome}/matugen/sway-colors.conf"
      output_path = "~/.config/sway/matugen-colors.conf"

      [templates.i3]
      input_path = "${config.xdg.configHome}/matugen/i3-colors.conf"
      output_path = "~/.config/i3/matugen-colors.conf"

      [templates.waybar]
      input_path = "${config.xdg.configHome}/matugen/waybar.css"
      output_path = "~/.config/waybar/matugen.css"

      [templates.swaync]
      input_path = "${config.xdg.configHome}/matugen/swaync.css"
      output_path = "~/.config/swaync/matugen.css"

      [templates.wofi]
      input_path = "${config.xdg.configHome}/matugen/wofi.css"
      output_path = "~/.config/wofi/matugen.css"

      [templates.rofi]
      input_path = "${config.xdg.configHome}/matugen/rofi.rasi"
      output_path = "~/.config/rofi/matugen.rasi"

      [templates.dunst]
      input_path = "${config.xdg.configHome}/matugen/dunst.conf"
      output_path = "~/.config/dunst/dunstrc"
    '';

    xdg.configFile."matugen/sway-colors.conf".text = ''
      set $matugen_background {{colors.background.default.hex}}
      set $matugen_surface {{colors.surface.default.hex}}
      set $matugen_foreground {{colors.on_surface.default.hex}}
      set $matugen_on_surface_variant {{colors.on_surface_variant.default.hex}}
      set $matugen_outline {{colors.outline.default.hex}}
      set $matugen_outline_variant {{colors.outline_variant.default.hex}}
      set $matugen_primary {{colors.primary.default.hex}}
      set $matugen_on_primary {{colors.on_primary.default.hex}}
      set $matugen_secondary {{colors.secondary.default.hex}}
      set $matugen_error {{colors.error.default.hex}}
      set $matugen_on_error {{colors.on_error.default.hex}}

      client.focused {{colors.primary.default.hex}} {{colors.surface.default.hex}} {{colors.on_surface.default.hex}} {{colors.secondary.default.hex}} {{colors.primary.default.hex}}
      client.focused_inactive {{colors.outline.default.hex}} {{colors.surface.default.hex}} {{colors.on_surface.default.hex}} {{colors.outline.default.hex}} {{colors.outline.default.hex}}
      client.unfocused {{colors.outline_variant.default.hex}} {{colors.surface.default.hex}} {{colors.on_surface_variant.default.hex}} {{colors.outline_variant.default.hex}} {{colors.outline_variant.default.hex}}
    '';

    xdg.configFile."matugen/i3-colors.conf".text = ''
      client.focused {{colors.primary.default.hex}} {{colors.surface.default.hex}} {{colors.on_surface.default.hex}} {{colors.secondary.default.hex}} {{colors.primary.default.hex}}
      client.focused_inactive {{colors.outline.default.hex}} {{colors.surface.default.hex}} {{colors.on_surface.default.hex}} {{colors.outline.default.hex}} {{colors.outline.default.hex}}
      client.unfocused {{colors.outline_variant.default.hex}} {{colors.surface.default.hex}} {{colors.on_surface_variant.default.hex}} {{colors.outline_variant.default.hex}} {{colors.outline_variant.default.hex}}
      client.urgent {{colors.error.default.hex}} {{colors.error.default.hex}} {{colors.on_error.default.hex}} {{colors.error.default.hex}} {{colors.error.default.hex}}
    '';

    xdg.configFile."matugen/rofi.rasi".text = ''
      * {
        background: {{colors.surface.default.hex}};
        foreground: {{colors.on_surface.default.hex}};
        normal-foreground: @foreground;
        normal-background: rgba ( 0, 0, 0, 0 % );
        alternate-normal-foreground: @foreground;
        alternate-normal-background: rgba ( 0, 0, 0, 0 % );
        selected-normal-foreground: {{colors.on_primary.default.hex}};
        selected-normal-background: {{colors.primary.default.hex}};
        urgent-foreground: {{colors.on_error.default.hex}};
        urgent-background: {{colors.error.default.hex}};
        selected-urgent-foreground: {{colors.on_error.default.hex}};
        selected-urgent-background: {{colors.error.default.hex}};
        border-color: {{colors.outline.default.hex}};
        separatorcolor: {{colors.outline_variant.default.hex}};
        background-color: rgba ( 0, 0, 0, 0 % );
        spacing: 4px;
      }

      window {
        background-color: @background;
        border: 1px;
        border-color: @border-color;
        border-radius: 0px;
        padding: 10px;
        width: 440px;
      }

      mainbox {
        background-color: @background;
        border: 0px;
        padding: 0px;
      }

      inputbar {
        background-color: {{colors.surface_container_high.default.hex}};
        border: 1px;
        border-color: @separatorcolor;
        padding: 8px 10px;
        spacing: 8px;
        children: [ prompt, entry ];
      }

      prompt {
        background-color: rgba ( 0, 0, 0, 0 % );
        text-color: @foreground;
      }

      entry {
        background-color: rgba ( 0, 0, 0, 0 % );
        text-color: @foreground;
      }

      listview {
        background-color: @background;
        columns: 1;
        fixed-height: false;
        lines: 8;
        padding: 8px 0px 0px;
        spacing: 2px;
      }

      element {
        background-color: rgba ( 0, 0, 0, 0 % );
        padding: 5px 8px;
      }

      element-text {
        background-color: inherit;
        text-color: inherit;
      }

      element.normal.normal {
        background-color: @normal-background;
        text-color: @normal-foreground;
      }

      element.selected.normal {
        background-color: @selected-normal-background;
        text-color: @selected-normal-foreground;
      }

      element.normal.urgent {
        background-color: @urgent-background;
        text-color: @urgent-foreground;
      }

      element.selected.urgent {
        background-color: @selected-urgent-background;
        text-color: @selected-urgent-foreground;
      }
    '';

    xdg.configFile."matugen/dunst.conf".text = ''
      [global]
      width = 360
      height = 260
      origin = top-right
      offset = 12x36
      font = "Monospace 10"
      markup = full
      format = "<b>%s</b>\n%b"
      alignment = left
      vertical_alignment = center
      padding = 8
      horizontal_padding = 8
      frame_width = 1
      frame_color = "{{colors.primary.default.hex}}"
      separator_color = "{{colors.outline_variant.default.hex}}"
      corner_radius = 0
      sort = yes
      show_age_threshold = 60
      stack_duplicates = true
      hide_duplicate_count = false
      show_indicators = yes
      icon_position = left
      max_icon_size = 48
      history_length = 20

      [urgency_low]
      background = "{{colors.surface.default.hex}}"
      foreground = "{{colors.on_surface_variant.default.hex}}"
      frame_color = "{{colors.outline_variant.default.hex}}"
      timeout = 5

      [urgency_normal]
      background = "{{colors.surface.default.hex}}"
      foreground = "{{colors.on_surface.default.hex}}"
      frame_color = "{{colors.primary.default.hex}}"
      timeout = 10

      [urgency_critical]
      background = "{{colors.error.default.hex}}"
      foreground = "{{colors.on_error.default.hex}}"
      frame_color = "{{colors.error.default.hex}}"
      timeout = 0
    '';
  }

  {
    xdg.configFile."matugen/waybar.css".text = ''
      @define-color background {{colors.background.default.hex}};
      @define-color foreground {{colors.on_surface.default.hex}};
      @define-color on_primary {{colors.on_primary.default.hex}};
      @define-color primary {{colors.primary.default.hex}};
      @define-color on_error {{colors.on_error.default.hex}};
      @define-color error {{colors.error.default.hex}};
    '';
  }

  {
    xdg.configFile."matugen/swaync.css".text = ''
      @define-color notification_bg {{colors.surface.default.hex}};
      @define-color notification_fg {{colors.on_surface.default.hex}};
      @define-color notification_border {{colors.primary.default.hex}};
      @define-color notification_hover {{colors.surface_container_high.default.hex}};
      @define-color notification_muted {{colors.on_surface_variant.default.hex}};
    '';
  }

  {
    xdg.configFile."matugen/wofi.css".text = ''
      @define-color wofi_background {{colors.background.default.hex}};
      @define-color wofi_surface {{colors.surface.default.hex}};
      @define-color wofi_foreground {{colors.on_surface.default.hex}};
      @define-color wofi_muted {{colors.on_surface_variant.default.hex}};
      @define-color wofi_outline {{colors.outline_variant.default.hex}};
      @define-color wofi_primary {{colors.primary.default.hex}};
      @define-color wofi_on_primary {{colors.on_primary.default.hex}};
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

  # Yazi: 
  {
    xdg.configFile."matugen/config.toml".text = ''
      [templates.yazi]
      input_path = "${config.xdg.configHome}/matugen/yazi.toml"
      output_path = "${config.xdg.configHome}/yazi/theme.toml"
    '';

    xdg.configFile."matugen/yazi.toml".text = ''
      [app]
      overall = { bg = "{{colors.background.default.hex}}" }

      [mgr]
      cwd = { fg = "{{colors.on_surface_variant.default.hex}}" }
      border_symbol = "│"
      border_style = { fg = "{{colors.outline_variant.default.hex}}" }
      marker_copied = { fg = "{{colors.tertiary.default.hex}}", bold = true }
      marker_cut = { fg = "{{colors.error.default.hex}}", bold = true }
      marker_selected = { fg = "{{colors.primary.default.hex}}", bold = true }
      count_copied = { fg = "{{colors.on_primary.default.hex}}", bg = "{{colors.primary.default.hex}}" }
      count_cut = { fg = "{{colors.on_error.default.hex}}", bg = "{{colors.error.default.hex}}" }
      count_selected = { fg = "{{colors.on_primary.default.hex}}", bg = "{{colors.primary.default.hex}}" }

      [indicator]
      current = { fg = "{{colors.primary.default.hex}}" }
      preview = { fg = "{{colors.outline.default.hex}}" }
      padding = { open = "", close = "" }

      [tabs]
      active = { fg = "{{colors.on_primary.default.hex}}", bg = "{{colors.primary.default.hex}}", bold = true }
      inactive = { fg = "{{colors.on_surface_variant.default.hex}}", bg = "{{colors.surface.default.hex}}" }

      [status]
      overall = { fg = "{{colors.on_surface_variant.default.hex}}", bg = "{{colors.surface.default.hex}}" }
      perm_read = { fg = "{{colors.primary.default.hex}}" }
      perm_write = { fg = "{{colors.secondary.default.hex}}" }
      perm_exec = { fg = "{{colors.tertiary.default.hex}}" }
      progress_label = { fg = "{{colors.on_primary.default.hex}}", bold = true }
      progress_normal = { fg = "{{colors.primary.default.hex}}", bg = "{{colors.surface_container_high.default.hex}}" }
      progress_error = { fg = "{{colors.on_error.default.hex}}", bg = "{{colors.error.default.hex}}" }

      [mode]
      normal_main = { fg = "{{colors.on_primary.default.hex}}", bg = "{{colors.primary.default.hex}}", bold = true }
      normal_alt = { fg = "{{colors.primary.default.hex}}", bg = "{{colors.surface.default.hex}}" }
      select_main = { fg = "{{colors.on_secondary.default.hex}}", bg = "{{colors.secondary.default.hex}}", bold = true }
      select_alt = { fg = "{{colors.secondary.default.hex}}", bg = "{{colors.surface.default.hex}}" }

      [input]
      border = { fg = "{{colors.outline_variant.default.hex}}" }
      title = { fg = "{{colors.primary.default.hex}}", bold = true }
      selected = { reversed = true }

      [confirm]
      border = { fg = "{{colors.outline_variant.default.hex}}" }
      title = { fg = "{{colors.primary.default.hex}}", bold = true }
      btn_yes = { fg = "{{colors.on_primary.default.hex}}", bg = "{{colors.primary.default.hex}}" }
      btn_no = { fg = "{{colors.on_surface.default.hex}}", bg = "{{colors.surface_container_high.default.hex}}" }

      [filetype]
      rules = [
        { url = "*/", fg = "{{colors.primary.default.hex}}" },
        { is = "exec", url = "*", fg = "{{colors.tertiary.default.hex}}" },
        { is = "link", url = "*", fg = "{{colors.secondary.default.hex}}" },
        { is = "orphan", url = "*", fg = "{{colors.error.default.hex}}" },
      ]
    '';
  }


]
