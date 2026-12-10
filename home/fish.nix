# Fish: оболочка, PATH и npm.
{ lib, pkgs, ... }:

lib.mkMerge [
  # Настройки fish
  {
    programs.fish = {
      enable = true;

      # Сокращения команд
      shellAbbrs = {
        # --- git ---
        gd = "git diff";
        ga = "git add .";
        gc = "git commit -am";
        gl = "git log";
        gs = "git status";
        gst = "git stash";
        gsp = "git stash pop";
        gp = "git push";
        gpl = "git pull";
        gsw = "git switch";
        gsm = "git switch main";
        gb = "git branch";
        gbd = "git branch -d";
        gco = "git checkout";
        gsh = "git show";

        # --- ls ---
        l = "ls";
        ll = "ls -l";
        la = "ls -a";
        lla = "ls -la";
      };

      shellAliases = {
        ls = "eza --icons --group-directories-first -1";
      };

      functions = {
        fastfetch = ''
          set -l colors ~/.config/kitty/matugen-colors.conf
          if test -r $colors
            set -l accent (string match -r --groups-only '^color2[[:space:]]+(#[[:xdigit:]]{6})' < $colors)
            if test -n "$accent"
              command fastfetch --color-keys "$accent" --color-title "$accent" --color-output "$accent" $argv
              return $status
            end
          end
          command fastfetch $argv
        '';

        fish_greeting = ''
          set_color normal
          hyfetch
        '';

        mark_prompt_start = {
          body = ''echo -en "\e]133;A\e\\"'';
          onEvent = "fish_prompt";
        };
      };

      interactiveShellInit = ''
        starship init fish | source
      '';

      shellInit = ''
        test -f ~/.config/fish/matugen-colors.fish; and source ~/.config/fish/matugen-colors.fish
      '';
    };
  }

  {
    home.packages = [ pkgs.hyfetch ];
  }

  # PATH и npm
  {
    home.sessionVariables = {
      NPM_CONFIG_PREFIX = "$HOME/.npm-global";
    };

    home.sessionPath = [
      "$HOME/.npm-global/bin"
      "$HOME/.local/bin"
    ];
  }
]
