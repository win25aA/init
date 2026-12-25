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

      url.default_page = "file:///home/winarowk/.config/qutebrowser/start.html";
      url.start_pages = [ "file:///home/winarowk/.config/qutebrowser/start.html" ];

      colors.webpage.preferred_color_scheme = "dark";

      # --- интерфейс ---
      tabs.show = "multiple";
      tabs.select_on_remove = "last-used";
      scrolling.bar = "never";
      window.title_format = "{perc}{current_title} — qutebrowser";
      hints.radius = 0;
    };

    # поиск по sf/sF (по умолчанию там duckduckgo)
    settings.content.user_stylesheets = [ "soundcloud.css" ];

    keyBindings.normal = {
      "J" = "tab-next";
      "K" = "tab-prev";
      "<Ctrl-Shift-t>" = "tab-restore";
      "<Ctrl-m>" = "tab-mute";
      "<Ctrl-j>" = "tab-move +";
      "<Ctrl-k>" = "tab-move -";
      "<Ctrl-Shift-d>" = "tab-close";
      ";M" = "hint links spawn mpv --no-terminal {url}";
      ";y" = "hint links yank";
      "yo" = "yank inline";
      "s" = "jseval -q var e = document.getElementById('search'); if (e) { e.style.display = 'inline-block'; e.focus(); }";
      "gC" = "open https://github.com";
      "gM" = "open https://mail.google.com";
      "gY" = "open https://youtube.com";
    };

    extraConfig = ''
      c.statusbar.padding = {"top": 4, "bottom": 4, "left": 8, "right": 8}

      c.url.searchengines = {
          "DEFAULT": "https://www.google.com/search?q={}",
          "!yt": "https://www.youtube.com/results?search_query={}",
          "!r34": "https://rule34.xxx/index.php?page=post&s=list&tags={}",
      }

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

      # поиск по sf/sF (по умолчанию там duckduckgo)
      c.url.searchengines = {
          "DEFAULT": "https://www.google.com/search?q={}",
          "g": "https://www.google.com/search?q={}",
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
