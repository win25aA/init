# Основные настройки i3: мониторы, рабочие столы, оформление и автозапуск.
{ pkgs, ... }:

{
  xsession.windowManager.i3 = {
    enable = true;
    package = pkgs.i3;

    config = {
      modifier = "Mod4";
      terminal = "kitty";
      menu = "${pkgs.rofi}/bin/rofi -show drun";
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

      # Как в Sway: первые пять рабочих столов на основном экране, остальные — на втором.
      workspaceOutputAssign =
        (map (n: { workspace = toString n; output = "DVI-D-1"; }) [ 1 2 3 4 5 ])
        ++ (map (n: { workspace = toString n; output = "HDMI-A-1"; }) [ 6 7 8 9 10 ]);

      # Сохраняем текущие разрешения и размещение мониторов.
      startup = [
        {
          command = "${pkgs.xrandr}/bin/xrandr --output DVI-D-1 --mode 1440x900 --pos 1024x0 --primary --output HDMI-A-1 --mode 1024x768 --pos 0x355";
          notification = false;
        }
        {
          command = "${pkgs.dbus}/bin/dbus-update-activation-environment --systemd DISPLAY XAUTHORITY XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP XDG_SESSION_TYPE";
          notification = false;
        }
        { command = "${pkgs.dunst}/bin/dunst"; notification = false; }
        { command = "gsr-ui"; notification = false; }
        { command = "AmneziaVPN"; notification = false; }
        { command = "vesktop"; notification = false; }
        { command = "steam -silent"; notification = false; }
        { command = "spotify"; notification = false; }
      ];
    };

    extraConfig = ''
      include ~/.config/i3/matugen-colors.conf

      for_window [class="kitty"] floating enable
      for_window [class="^([Vv]esktop)$"] move scratchpad
      for_window [class="^([Ss]potify)$"] move scratchpad
    '';
  };
}
