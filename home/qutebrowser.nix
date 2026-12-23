{ pkgs, ... }:

{
  programs.qutebrowser = {
    enable = true;
    package = pkgs.qutebrowser.override { enableWideVine = true; };

    settings = {
      auto_save = {
        session = true;
        interval = 15000;
      };
      confirm_quit = [ "downloads" ];

      content = {
        blocking = {
          enabled = true;
          method = "auto";
          adblock.lists = [
            "https://easylist.to/easylist/easylist.txt"
            "https://easylist.to/easylist/easyprivacy.txt"
            "https://filters.adtidy.org/extension/ublock/filters/1.txt"
            "https://filters.adtidy.org/extension/ublock/filters/15.txt"
            "https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/filters.txt"
            "https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/annoyances.txt"
            "https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/badware.txt"
            "https://easylist-downloads.adblockplus.org/advblock.txt"
            "https://filters.adtidy.org/extension/ublock/filters/2.txt"
          ];
        };
        cookies.accept = "no-3rdparty";
        headers.do_not_track = true;
      };

      tabs.last_close = "ignore";
      hints.chars = "asdfghjkl";

      url.default_page = "https://www.google.com";
      url.start_pages = [ "https://www.google.com" ];

      colors.webpage.preferred_color_scheme = "dark";
    };

    settings.content.user_stylesheets = [ "soundcloud.css" ];

    keyBindings.normal = {
      "J" = "tab-next";
      "K" = "tab-prev";
      "<Ctrl-Shift-t>" = "tab-restore";
      "<Ctrl-m>" = "tab-mute";
    };

    extraConfig = ''
      c.url.searchengines = {
          "DEFAULT": "https://www.google.com/search?q={}",
          "!yt": "https://www.youtube.com/results?search_query={}",
          "!r34": "https://rule34.xxx/index.php?page=post&s=list&tags={}",
      }

      # ЙЦУКЕН -> QWERTY: биндинги срабатывают на русской раскладке.
      # Маппинг используется только для поиска биндинга; в полях ввода
      # кириллица печатается как обычно.
      c.bindings.key_mappings = {
          "й": "q", "Й": "Q", "ц": "w", "Ц": "W", "у": "e", "У": "E",
          "к": "r", "К": "R", "е": "t", "Е": "T", "н": "y", "Н": "Y",
          "г": "u", "Г": "U", "ш": "i", "Ш": "I", "щ": "o", "Щ": "O",
          "з": "p", "З": "P", "х": "[", "Х": "{", "ъ": "]", "Ъ": "}",
          "ф": "a", "Ф": "A", "ы": "s", "Ы": "S", "в": "d", "В": "D",
          "а": "f", "А": "F", "п": "g", "П": "G", "р": "h", "Р": "H",
          "о": "j", "О": "J", "л": "k", "Л": "K", "д": "l", "Д": "L",
          "ж": ";", "Ж": ":", "э": "'", "Э": "\"",
          "я": "z", "Я": "Z", "ч": "x", "Ч": "X", "с": "c", "С": "C",
          "м": "v", "М": "V", "и": "b", "И": "B", "т": "n", "Т": "N",
          "ь": "m", "Ь": "M", "б": ",", "Б": "<", "ю": ".", "Ю": ">",
      }

      config.source("matugen-colors.py")
    '';
  };

  xdg.configFile."qutebrowser/soundcloud.css".text = ''
    .sound__cover .sc-button-play,
    .sound .playButton {
        opacity: 1 !important;
        visibility: visible !important;
        pointer-events: auto !important;
    }
  '';
}
