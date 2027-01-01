{ ... }:

{
  # Скрипт настройки мониторов при старте i3.
  # Его можно прочитать и поправить без пересборки: ~/.config/i3/display-setup.sh
  xdg.configFile."i3/display-setup.sh" = {
    executable = true;
    text = ''
      #!/bin/sh

      # DVI-D-0 — основной монитор (справа), HDMI-0 — второй (слева).
      # Если подключён только один монитор, он станет основным в позиции 0x0.
      wallpaper="/etc/nixos/wallpapers/wallpapers-2.jpg"

      is_connected() {
        xrandr --query | grep -q "^$1 connected"
      }

      dvi_ok="no"
      hdmi_ok="no"
      is_connected DVI-D-0 && dvi_ok="yes"
      is_connected HDMI-0 && hdmi_ok="yes"

      if [ "$dvi_ok" = "yes" ] && [ "$hdmi_ok" = "yes" ]; then
        # Два монитора: HDMI слева, DVI справа и основной.
        xrandr \
          --output DVI-D-0 --mode 1440x900 --rate 74.98 --pos 1024x0 --primary \
          --output HDMI-0 --mode 1024x768 --rate 70.07 --pos 0x355
      elif [ "$dvi_ok" = "yes" ]; then
        # Только DVI.
        xrandr --output DVI-D-0 --mode 1440x900 --rate 74.98 --pos 0x0 --primary
      elif [ "$hdmi_ok" = "yes" ]; then
        # Только HDMI.
        xrandr --output HDMI-0 --mode 1024x768 --rate 70.07 --pos 0x0 --primary
      else
        # Ничего не нашли — пусть X сама выберет режим.
        xrandr --auto
      fi

      # Курсор и обои ставим в любом случае, даже если xrandr не сработал.
      xsetroot -cursor_name left_ptr
      feh --bg-fill "$wallpaper"
    '';
  };
}
