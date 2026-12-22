# qutebrowser: палитра matugen, приватность, darkmode сайтов
{ ... }:

{
  programs.qutebrowser = {
    enable = true;

    settings = {
      # --- сессия ---
      auto_save = {
        session = true;
        interval = 15000;
      };
      confirm_quit = [ "downloads" ];

      # --- приватность/реклама по минимуму ---
      content = {
        blocking = {
          enabled = true;
          method = "auto";
          adblock.lists = [
            "https://easylist.to/easylist/easylist.txt"
            "https://easylist.to/easylist/easyprivacy.txt"
          ];
        };
        cookies.accept = "no-3rdparty";
        headers.do_not_track = true;
      };

      # --- тёмный режим сайтов ---
      colors.webpage = {
        preferred_color_scheme = "dark";
        darkmode = {
          enabled = true;
          brightness = { bg = 0.45; fg = 0.85; };
          threshold = { bg = 55; text = 155; };
          policy.images = 2; # smart
        };
      };

      # --- горячие клавиши: с Sway ($mod) не пересекаются ---
      bindings.commands = {
        "J" = "tab-next";
        "K" = "tab-prev";
        "<Ctrl-Shift-t>" = "tab-restore";
      };
    };

    # Цвета перегенерируются matugen'ом при смене обоев:
    #   matugen image <путь-к-обоям> && qutebrowser :config-source
    extraConfig = ''
      config.source("matugen-colors.py")
    '';
  };

  # Шаблон matugen -> ~/.config/qutebrowser/matugen-colors.py
  # (запись в templates — в home/matugen.nix)
  xdg.configFile."matugen/qutebrowser-colors.py".text = ''
    # Перегенерируется matugen'ом; подключается через config.source().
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
    c.colors.statusbar.url.success.fg = "{{colors.primary.default.hex}}"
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
