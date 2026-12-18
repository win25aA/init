# Одна фиксированная картинка для обеих сессий; без отдельного скрипта и состояния.
{ pkgs, ... }:

let
  wallpaper = "/etc/nixos/wallpapers/wallpapers.jpg";
in
{
  wayland.windowManager.sway.config.startup = [
    { command = "${pkgs.swaybg}/bin/swaybg -i ${wallpaper} -m fill"; }
  ];

  xsession.windowManager.i3.config.startup = [
    { command = "${pkgs.feh}/bin/feh --bg-fill ${wallpaper}"; }
  ];
}
