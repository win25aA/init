{
  config,
  lib,
  pkgs,
  ...
}:

let

  qtAppearance = {
    color_scheme_path = "${config.xdg.configHome}/qt6ct/colors/matugen.conf";
    custom_palette = true;
    icon_theme = "Papirus";
    style = "Fusion";
  };
in
lib.mkMerge [

  {
    #adw-gtk3
    gtk = {
      enable = true;
      theme = {
        name = "adw-gtk3-dark";
        package = pkgs.adw-gtk3;
      };
      iconTheme = {
        name = "Papirus";
        package = pkgs.papirus-icon-theme;
      };
      font = {
        name = "Inter";
        size = 11;
      };

      gtk3.extraCss = ''@import url("matugen-colors.css");'';
      gtk4.extraCss = ''@import url("matugen-colors.css");'';
    };

    qt = {
      enable = true;
      platformTheme.name = "qtct";

      qt5ctSettings.Appearance = qtAppearance;
      qt6ctSettings.Appearance = qtAppearance;
    };
  }

  {
    home.pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;

      gtk.enable = true;
      x11.enable = true;
    };
  }
]
