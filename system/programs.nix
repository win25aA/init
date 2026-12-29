
{ pkgs, ... }:

{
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

  security.doas.enable = true;
  security.doas.extraRules = [
    {
      groups = [ "wheel" ];
      keepEnv = true;
      persist = true;
    }
  ];

  services.gvfs.enable = true;

  security.pam.services.swaylock = {
    enableGnomeKeyring = true;
  };

  #virt-manager + swtpm для uefi-гостей
  programs.virt-manager.enable = true;
  virtualisation.libvirtd = {
    enable = true;
    qemu.swtpm.enable = true;
  };
  virtualisation.spiceUSBRedirection.enable = true;

  environment.systemPackages = with pkgs; [
    qbittorrent
    vesktop
    ayugram-desktop
    spotify-session 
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
    # Инструменты sway: обои, скриншоты, уведомления, лаунчер, запись.
    mpvpaper
    sway-contrib.grimshot
    swaynotificationcenter
    wofi
    swaybg
    # Инструменты i3: уведомления, обои, скриншоты, лаунчер.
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

    wl-clipboard
    slurp
    pamixer
    cliphist
    libnotify
  ];
}
