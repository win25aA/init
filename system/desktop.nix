{ lib, pkgs, ... }:

lib.mkMerge [

  {
    #sddm
    services.displayManager.sddm = {
      enable = true;
      # Обе сессии: SDDM при включённом xserver регистрирует
      # и wayland-sessions (sway), и xsessions (i3).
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
      "L+ /var/lib/sddm-wallpaper/wallpaper - - - - /etc/nixos/wallpapers/wallpapers-2.jpg"
    ];
  }

  {
    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    environment.systemPackages = with pkgs; [
      xwayland-satellite
      brightnessctl
    ];
  }

  {
    programs.sway = {
      enable = false;
      package = pkgs.swayfx;
      wrapperFeatures.gtk = true;
      extraOptions = [ "--unsupported-gpu" ];

      extraSessionCommands = ''
        export WLR_NO_HARDWARE_CURSORS=1
        export LIBVA_DRIVER_NAME=nvidia
        export GBM_BACKEND=nvidia-drm
        export __GLX_VENDOR_LIBRARY_NAME=nvidia
        export NVD_BACKEND=direct

        export XDG_CURRENT_DESKTOP=sway
        export XDG_SESSION_DESKTOP=sway
        export XDG_SESSION_TYPE=wayland
      '';
    };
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
    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
        xdg-desktop-portal-wlr
      ];

      config.common.default = [ "gtk" ];

      config.sway = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
      };

      wlr = {
        enable = true;
        settings.screencast = {
          max_fps = 60;
          chooser_type = "dmenu";
          chooser_cmd = "${pkgs.wmenu}/bin/wmenu -p 'Select a screen to share:' -l 10";
        };
      };
    };
  }

  {
    #шрифты
    fonts.enableDefaultPackages = false;

    fonts.fontconfig.defaultFonts = {
      sansSerif = [
        "DejaVu Sans"
        "Liberation Sans"
      ];
      serif = [
        "DejaVu Serif"
        "Liberation Serif"
      ];
      monospace = [
        "DejaVu Sans Mono"
        "Liberation Mono"
      ];
      emoji = [ "Noto Color Emoji" ];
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
