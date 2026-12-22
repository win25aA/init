# Matugen: цвета из обоев
{ config, lib, pkgs, ... }:

let
  cfg = config.xdg.configHome;

  # Общая строка активной/неактивной/выключенной палитры Qt; палитру создаёт Matugen.
  qtColors = "{{colors.on_background.default.hex}}, {{colors.surface.default.hex}}, #ffffff, #cacaca, #9f9f9f, #b8b8b8, {{colors.on_background.default.hex}}, #ffffff, {{colors.on_surface.default.hex}}, {{colors.background.default.hex}}, {{colors.background.default.hex}}, {{colors.shadow.default.hex}}, {{colors.primary_container.default.hex}}, {{colors.on_primary_container.default.hex}}, {{colors.secondary.default.hex}}, {{colors.primary.default.hex}}, {{colors.surface.default.hex}}, {{colors.scrim.default.hex}}, {{colors.surface.default.hex}}, {{colors.on_surface.default.hex}}, {{colors.secondary.default.hex}}";
in
lib.mkMerge [
  # ~/.config/matugen/config.toml: для каждого шаблона — откуда читать и куда писать цвета.
  {
    xdg.configFile."matugen/config.toml".source =
      (pkgs.formats.toml { }).generate "matugen-config.toml" {
        config = {
          image_mode = "dark";
          source_color_index = 0;
        };
        templates = {
          qtct = {
            input_path = "${cfg}/matugen/qtct-colors.conf";
            output_path = "${cfg}/qt6ct/colors/matugen.conf";
          };
          sddm = {
            input_path = "${cfg}/matugen/sddm-colors.conf";
            output_path = "~/.cache/matugen/sddm-colors.conf";
          };
          kitty = {
            input_path = "${cfg}/matugen/kitty.conf";
            output_path = "${cfg}/kitty/matugen-colors.conf";
          };
          sway = {
            input_path = "${cfg}/matugen/sway-colors.conf";
            output_path = "${cfg}/sway/matugen-colors.conf";
          };
          waybar = {
            input_path = "${cfg}/matugen/waybar.css";
            output_path = "${cfg}/waybar/matugen.css";
          };
          swaync = {
            input_path = "${cfg}/matugen/swaync.css";
            output_path = "${cfg}/swaync/matugen.css";
          };
          wofi = {
            input_path = "${cfg}/matugen/wofi.css";
            output_path = "${cfg}/wofi/matugen.css";
          };
          btop = {
            input_path = "${cfg}/matugen/btop-colors.theme";
            output_path = "${cfg}/btop/themes/matugen.theme";
          };
          fish = {
            input_path = "${cfg}/matugen/fish-colors.fish";
            output_path = "${cfg}/fish/matugen-colors.fish";
          };
          gtk3 = {
            input_path = "${cfg}/matugen/gtk-colors.css";
            output_path = "${cfg}/gtk-3.0/matugen-colors.css";
          };
          gtk4 = {
            input_path = "${cfg}/matugen/gtk-colors.css";
            output_path = "${cfg}/gtk-4.0/matugen-colors.css";
          };
          yazi = {
            input_path = "${cfg}/matugen/yazi.toml";
            output_path = "${cfg}/yazi/theme.toml";
          };
          qutebrowser = {
            input_path = "${cfg}/matugen/qutebrowser-colors.py";
            output_path = "${cfg}/qutebrowser/matugen-colors.py";
          };
        };
      };
  }

  # Qt 5/6
  {
    xdg.configFile."matugen/qtct-colors.conf".text = ''
      [ColorScheme]
      active_colors=${qtColors}
      inactive_colors=${qtColors}
      disabled_colors=${qtColors}
    '';
  }

  # SDDM
  {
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

  # qutebrowser: статусбар, вкладки, подсказки, рамки, комплишн
  {
    xdg.configFile."matugen/qutebrowser-colors.py".text = ''
      # Перегенерируется matugen'ом; подключается через config.source() в config.py.
      # --- статусбар ---
      c.colors.statusbar.normal.bg = "{{colors.surface.default.hex}}"
      c.colors.statusbar.normal.fg = "{{colors.on_surface.default.hex}}"
      c.colors.statusbar.insert.bg = "{{colors.primary.default.hex}}"
      c.colors.statusbar.insert.fg = "{{colors.on_primary.default.hex}}"
      c.colors.statusbar.command.bg = "{{colors.surface_container_high.default.hex}}"
      c.colors.statusbar.command.fg = "{{colors.on_surface.default.hex}}"
      c.colors.statusbar.command.private.bg = "{{colors.surface_variant.default.hex}}"
      c.colors.statusbar.caret.bg = "{{colors.tertiary.default.hex}}"
      c.colors.statusbar.caret.selection.bg = "{{colors.secondary.default.hex}}"
      c.colors.statusbar.url.fg = "{{colors.on_surface_variant.default.hex}}"
      c.colors.statusbar.url.success.http.fg = "{{colors.primary.default.hex}}"
      c.colors.statusbar.url.warn.fg = "{{colors.secondary.default.hex}}"
      c.colors.statusbar.url.error.fg = "{{colors.error.default.hex}}"
      c.colors.statusbar.url.hover.fg = "{{colors.tertiary.default.hex}}"
      c.colors.statusbar.progress.bg = "{{colors.primary.default.hex}}"
      c.colors.statusbar.private.bg = "{{colors.surface_container.default.hex}}"

      # --- вкладки ---
      c.colors.tabs.bar.bg = "{{colors.background.default.hex}}"
      c.colors.tabs.even.bg = "{{colors.surface.default.hex}}"
      c.colors.tabs.even.fg = "{{colors.on_surface.default.hex}}"
      c.colors.tabs.odd.bg = "{{colors.surface_container.default.hex}}"
      c.colors.tabs.odd.fg = "{{colors.on_surface.default.hex}}"
      c.colors.tabs.selected.even.bg = "{{colors.primary.default.hex}}"
      c.colors.tabs.selected.even.fg = "{{colors.on_primary.default.hex}}"
      c.colors.tabs.selected.odd.bg = "{{colors.primary.default.hex}}"
      c.colors.tabs.selected.odd.fg = "{{colors.on_primary.default.hex}}"
      c.colors.tabs.indicator.error = "{{colors.error.default.hex}}"

      # --- подсказки ---
      c.colors.hints.bg = "{{colors.primary.default.hex}}"
      c.colors.hints.fg = "{{colors.on_primary.default.hex}}"
      c.colors.hints.match.fg = "{{colors.tertiary.default.hex}}"

      # --- рамки, меню, комплишн ---
      c.colors.contextmenu.menu.bg = "{{colors.surface.default.hex}}"
      c.colors.contextmenu.menu.fg = "{{colors.on_surface.default.hex}}"
      c.colors.contextmenu.selected.bg = "{{colors.primary.default.hex}}"
      c.colors.contextmenu.selected.fg = "{{colors.on_primary.default.hex}}"
      c.colors.completion.fg = "{{colors.on_surface.default.hex}}"
      c.colors.completion.odd.bg = "{{colors.surface.default.hex}}"
      c.colors.completion.even.bg = "{{colors.surface_container.default.hex}}"
      c.colors.completion.match.fg = "{{colors.primary.default.hex}}"
      c.colors.completion.category.bg = "{{colors.surface_container_high.default.hex}}"
      c.colors.completion.category.fg = "{{colors.primary.default.hex}}"
      c.colors.completion.item.selected.fg = "{{colors.on_primary.default.hex}}"
      c.colors.completion.item.selected.bg = "{{colors.primary.default.hex}}"
      c.colors.completion.item.selected.border.top = "{{colors.primary.default.hex}}"
      c.colors.completion.item.selected.border.bottom = "{{colors.primary.default.hex}}"
      c.colors.completion.scrollbar.bg = "{{colors.surface_container_high.default.hex}}"
      c.colors.completion.scrollbar.fg = "{{colors.outline_variant.default.hex}}"

      # --- фон страницы и сообщения (рамки уведомлений) ---
      c.colors.webpage.bg = "{{colors.background.default.hex}}"
      c.colors.messages.error.bg = "{{colors.error_container.default.hex}}"
      c.colors.messages.error.fg = "{{colors.on_error_container.default.hex}}"
      c.colors.messages.warning.bg = "{{colors.secondary_container.default.hex}}"
      c.colors.messages.warning.fg = "{{colors.on_secondary_container.default.hex}}"
      c.colors.messages.info.bg = "{{colors.surface_container_high.default.hex}}"
      c.colors.messages.info.fg = "{{colors.on_surface.default.hex}}"
    '';
  }
]

