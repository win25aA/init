{ pkgs, ... }:

{
  xsession.windowManager.i3 = {
    enable = true;
    package = pkgs.i3;

    config = {
      modifier = "Mod4";
      bars = [ ];

      window = {
        border = 2;
        titlebar = false;
      };
      floating = {
        modifier = "Mod4";
        border = 2;
        titlebar = false;
      };
      gaps = {
        inner = 5;
        outer = 10;
      };
      focus.wrapping = "no";

      workspaceOutputAssign = [
        {
          workspace = "1";
          output = "DVI-D-0";
        }
        {
          workspace = "2";
          output = "DVI-D-0";
        }
        {
          workspace = "3";
          output = "DVI-D-0";
        }
        {
          workspace = "4";
          output = "DVI-D-0";
        }
        {
          workspace = "5";
          output = "DVI-D-0";
        }
        {
          workspace = "6";
          output = "HDMI-0";
        }
        {
          workspace = "7";
          output = "HDMI-0";
        }
        {
          workspace = "8";
          output = "HDMI-0";
        }
        {
          workspace = "9";
          output = "HDMI-0";
        }
        {
          workspace = "10";
          output = "HDMI-0";
        }
      ];

      startup = [
        {
          command = "xset s off -dpms";
          notification = false;
        }
        {
          command = "xrandr --output DVI-D-0 --mode 1440x900 --rate 74.98 --pos 1024x0 --primary --output HDMI-0 --mode 1024x768 --rate 70.07 --pos 0x355 && xsetroot -cursor_name left_ptr && feh --bg-fill /etc/nixos/wallpapers/wallpapers-2.jpg";
          notification = false;
        }
        {
          command = "flameshot";
          notification = false;
        }
        {
          command = "gsr-ui";
          notification = false;
        }
        {
          command = "AmneziaVPN";
          notification = false;
        }
        {
          command = "vesktop";
          notification = false;
        }
        {
          command = "steam -silent";
          notification = false;
        }
        {
          command = "spotify";
          notification = false;
        }
      ];

      window.commands = [
        {
          criteria.class = "kitty";
          command = "floating enable";
        }
        {
          criteria.class = "^([Vv]esktop)$";
          command = "move scratchpad";
        }
        {
          criteria.class = "^([Ss]potify)$";
          command = "move scratchpad";
        }
        {
          criteria.floating = true;
          command = "border pixel 2";
        }
      ];
    };
  };
}
