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

    # Цвета — из шаблона matugen (home/matugen.nix). Применение:
    #   matugen image <путь-к-обоям> && qutebrowser :config-source
    extraConfig = ''
      config.source("matugen-colors.py")
    '';
  };
}
