{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

lib.mkMerge [

  {
    #kitty
    programs.kitty = {
      enable = true;
      extraConfig = ''

        include matugen-colors.conf

        font_family      FreeMono
        font_size 11.0

        cursor_shape beam
        cursor_trail 1
        remember_window_size no
        confirm_os_window_close 0
        hide_window_decorations yes
        window_border_width 0
        window_margin_width 0
        background_opacity 1.0
        background_blur 1

        shell fish

        map ctrl+c    copy_or_interrupt
        map ctrl+v    paste_from_clipboard

        map ctrl+f   launch --location=hsplit --allow-remote-control kitty +kitten search.py @active-kitty-window-id
        map kitty_mod+f   launch --location=hsplit --allow-remote-control kitty +kitten search.py @active-kitty-window-id

        map page_up    scroll_page_up
        map page_down    scroll_page_down

        tab_bar_style hidden

        # BEGIN/END_KITTY_THEME 
        # BEGIN_KITTY_THEME
        include current-theme.conf
        # END_KITTY_THEME
      '';
    };
  }

  {
    #fastfetch: конфиг-шаблон, цвета в него подставляет matugen
    xdg.configFile."matugen/fastfetch.jsonc".text = ''
      {
        "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
        "display": {
          "separator": "  ",
          "color": {
            "keys": "{{colors.primary.default.hex}}",
            "title": "{{colors.primary.default.hex}}",
            "output": "{{colors.on_surface.default.hex}}"
          }
        },
        "modules": [
          "title",
          {
            "type": "custom",
            "format": "--------------------------"
          },
          {
            "type": "os",
            "key": "-"
          },
          {
            "type": "kernel",
            "key": "-"
          },
          {
            "type": "cpu",
            "key": "-"
          },
          {
            "type": "gpu",
            "key": "-"
          },
          {
            "type": "memory",
            "key": "-"
          },
          {
            "type": "shell",
            "key": "-"
          },
          {
            "type": "terminal",
            "key": "-"
          },
          {
            "type": "wm",
            "key": "-"
          },
          {
            "type": "uptime",
            "key": "-"
          },
          {
            "type": "disk",
            "key": "-"
          }
        ]
      }
    '';

    programs.fastfetch.enable = true;
  }

  {
    #btop
    programs.btop = {
      enable = true;
      package = pkgs.btop.override { cudaSupport = true; };
      settings = {
        color_theme = "matugen";
        truecolor = true;
      };
    };
  }

  {
    #fish
    programs.fish = {
      enable = true;

      shellAliases = {
        ls = "eza --icons --group-directories-first -1";
      };

      functions = {

        fish_greeting = ''
          set_color normal
          hyfetch
        '';

        mark_prompt_start = {
          body = ''echo -en "\e]133;A\e\\"'';
          onEvent = "fish_prompt";
        };
      };

      shellInit = ''
        test -f ~/.config/fish/matugen-colors.fish; and source ~/.config/fish/matugen-colors.fish
      '';
    };

    programs.starship.enable = true;

    home.packages = [ pkgs.hyfetch ];

    home.sessionVariables = {
      NPM_CONFIG_PREFIX = "$HOME/.npm-global";
    };

    home.sessionPath = [
      "$HOME/.npm-global/bin"
      "$HOME/.local/bin"
    ];
  }
]
