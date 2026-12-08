# Минималистичный лаунчер: без иконок, цвета из Matugen.
{ config, pkgs, ... }:

let
  colorsPath = "${config.xdg.configHome}/fuzzel/colors.ini";

in
{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        include = colorsPath;
        font = "DejaVu Sans:size=12";
        terminal = "${pkgs.kitty}/bin/kitty -e";
        icons-enabled = "no";
        prompt = ">";
        placeholder = "Поиск приложений";
        lines = 7;
        width = 32;
        horizontal-pad = 18;
        vertical-pad = 12;
        inner-pad = 8;
        line-height = 24;
      };
      border = {
        width = 1;
        radius = 0;
        selection-radius = 0;
      };
    };
  };
}
