# qutebrowser: палитра matugen, приватность, darkmode сайтов
{ pkgs, ... }:

{
  programs.qutebrowser = {
    enable = true;

    # Widevine (DRM) — Netflix, Prime Video и т.п. Тянет unfree-пакет
    # widevine-cdm: если сборка ругнётся на unfree, разреши их в конфиге NixOS
    package = pkgs.qutebrowser.override { enableWideVine = true; };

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

      # --- поиск: Google по умолчанию, остальные через префиксы ---
      url.searchengines = {
        "DEFAULT" = "https://www.google.com/search?q={}";
        "!yt" = "https://www.youtube.com/results?search_query={}";
        "!r34" = "https://rule34.xxx/index.php?page=post&s=list&tags={}";
      };

      # --- вкладки: не закрывать браузер по случайному `d` ---
      tabs.last_close = "ignore";

      # --- hints: выбор ссылок буквами с главного ряда ---
      hints.chars = "asdfghjkl";

      # --- тёмный режим сайтов ---
      colors.webpage = {
        preferred_color_scheme = "dark";
        darkmode = {
          enabled = true;
          policy.images = "smart";
        };
      };
    };

    # --- горячие клавиши: с Sway ($mod) не пересекаются ---
    # keyBindings — отдельная опция HM, а не settings: qutebrowser не имеет
    # настроек вида keyBindings.normal.<key>, только dict keyBindings.normal
    keyBindings.normal = {
      "J" = "tab-next";
      "K" = "tab-prev";
      "<Ctrl-Shift-t>" = "tab-restore";
    };

    # Цвета — из шаблона matugen (home/matugen.nix). Применение:
    #   matugen image <путь-к-обоям> && qutebrowser :config-source
    extraConfig = ''
      config.source("matugen-colors.py")
    '';
  };
}
