# Рабочий стол (системная часть): экран входа, сессии, порталы, шрифты, темы.
{ lib, pkgs, ... }:

lib.mkMerge [
  # SDDM
  {
    # Qt-компоненты, которые использует локальная тема SDDM (виртуальная клавиатура, SVG и медиа).
    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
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
      "L+ /var/lib/sddm-wallpaper/wallpaper - - - - /etc/nixos/wallpapers/wallpapers.jpg"
    ];
  }

  # X11
  {
    environment.systemPackages = with pkgs; [
      brightnessctl
    ];
  }

  # X11 и i3: настройки пользователя в home/i3/
  {
    services.xserver = {
      enable = true;

      # Жёсткий DPI: без него NVIDIA берёт физические размеры из EDID, и при
      # двух разных мониторах X сообщает приложениям асимметричный DPI
      # (96×76) — шрифты и интерфейсы мельчают по сравнению со sway, где
      # scale = 1 (эквивалент честных 96 dpi).
      dpi = 96;

      # i3 регистрируется как сессия SDDM; конфиг генерирует Home Manager.
      windowManager.i3 = {
        enable = true;
        # dmenu и i3status из списка по умолчанию не нужны: лаунчер — Rofi,
        # панель — Polybar.
        extraPackages = [ ];
      };
    };
  }

  # XDG-порталы
  {
    # GTK обслуживает общие диалоги; отдельный портал для X11-сессии не нужен.
    # Сессия i3 из windowManager регистрируется как «none+i3», поэтому
    # достаточно общего правила common — без отдельного блока под имя сессии.
    xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

      config.common.default = [ "gtk" ];
    };
  }

  # Шрифты.
  {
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

  # Темы: пользовательские настройки в home/theming.nix
  {
    programs.dconf.enable = true;

    environment.systemPackages = with pkgs; [
      adw-gtk3
      papirus-icon-theme
      matugen
    ];
  }
]
