
{ lib, pkgs, ... }:

lib.mkMerge [

  {
    #sddm
    services.displayManager.sddm = {
      enable = true;
      # i3 — X11-сессия, поэтому и SDDM запускаем на X11.
      wayland.enable = false;
      theme = "simple-sddm-2";
      extraPackages = with pkgs.kdePackages; [
        qtmultimedia
        qtsvg
        qtimageformats
        qtvirtualkeyboard
      ];
    };

    environment.systemPackages = with pkgs; [
      simple-sddm-2-theme
    ];

    systemd.tmpfiles.rules = [
      "d /var/lib/sddm-wallpaper 0755 winarowk users - -"
      "L+ /var/lib/sddm-wallpaper/wallpaper - - - - /etc/nixos/wallpapers/wallpapers-3.jpg"
    ];
  }

  {
    environment.systemPackages = with pkgs; [
      brightnessctl
    ];
  }

  {
    services.xserver = {
      enable = true;

      # Фиксированный DPI 96: без него NVIDIA берёт размеры из EDID
      # и шрифты получаются слишком мелкими.
      dpi = 96;

      # i3 как сессия SDDM; конфиг генерирует Home Manager.
      windowManager.i3 = {
        enable = true;
        extraPackages = [ ];
      };
    };
  }

  {
    # GTK обслуживает общие диалоги в X11-сессии i3.
    xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

      config.common.default = [ "gtk" ];
    };
  }

  {
    #шрифты
    fonts.enableDefaultPackages = false;

    fonts.fontconfig.defaultFonts = {
      sansSerif = [ "DejaVu Sans" "Liberation Sans" ];
      serif     = [ "DejaVu Serif" "Liberation Serif" ];
      monospace = [ "DejaVu Sans Mono" "Liberation Mono" ];
      emoji     = [ "Noto Color Emoji" ];
    };

    fonts.packages = with pkgs; [
      dejavu_fonts
      freefont_ttf
      nerd-fonts.jetbrains-mono
      liberation_ttf
      unifont
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      corefonts
    ];
  }

  {
    programs.dconf.enable = true;

    environment.systemPackages = with pkgs; [
      adw-gtk3
      papirus-icon-theme
      matugen
    ];
  }
]
