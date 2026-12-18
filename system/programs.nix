# Программы системы. Поиск: `nf название`.
{ pkgs, ... }:

{
  # Программы с отдельными настройками (вместо простого добавления в systemPackages).
  programs.firefox.enable = true;
  programs.yazi.enable = true;

  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true;
    gtk.enable = true;
  };

  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };

  # GVFS даёт файловым менеджерам интеграцию с корзиной, съёмными томами и удалёнными ресурсами.
  services.gvfs.enable = true;

  programs.virt-manager.enable = true;
  virtualisation.libvirtd = {
    enable = true;
    qemu.swtpm.enable = true;
  };
  virtualisation.spiceUSBRedirection.enable = true;

  # Остальные приложения, утилиты и инструменты; для поиска по конфигу есть fish-функция nf.
  environment.systemPackages = with pkgs; [
    qbittorrent
    vesktop
    ayugram-desktop
    spotify-session # Локальная обёртка Spotify/SpotX; см. pkgs/spotify-session.nix.
    vlc
    codex
    musikcube
    amberol
    pinta
    gimp
    cava
    pyradio
    mpv
    loupe
    yt-dlp
    mpvpaper
    sway-contrib.grimshot
    swaynotificationcenter
    wofi
    swaybg
    # X11-инструменты i3; Wayland-инструменты выше оставлены для Sway.
    dunst
    feh
    flameshot
    rofi
    wine64
    winetricks
    protontricks
    bottles
    prismlauncher
    osu-lazer-bin
    git
    nodejs_22
    python3
    python3Packages.pip
    uv
    opencode-desktop
    opencode
    thunar
    tumbler
    ffmpegthumbnailer
    # Обёртка включает qt6ct для PeaZip, чтобы он использовал настроенную Qt-тему.
    (symlinkJoin {
      name = "peazip-themed"; paths = [ peazip ];
      nativeBuildInputs = [ makeWrapper ];
      postBuild = ''wrapProgram "$out/bin/peazip" --set QT_QPA_PLATFORMTHEME qt6ct'';
    })
    file-roller
    zip
    unzip
    micro
    mousepad
    eza
    starship
    wget
    mtr
    hyfetch
    asciiquarium
    pavucontrol
    wiremix
    gparted
    gptfdisk
    ncdu
    # Утилиты для обслуживания файловых систем и дисков.
    btrfs-progs
    exfatprogs
    ntfs3g
    dosfstools
    mtools
    smartmontools
    gnome-disk-utility
    libimobiledevice
    ifuse
    android-tools
    appimage-run
  ];
}
