{
  lib,
  pkgs,
  inputs,
  ...
}:

lib.mkMerge [

  #nix: flakes, garbage collection
  {
    nixpkgs.config.allowUnfree = true;

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
    nix.settings.auto-optimise-store = true;
  }

  {
    nixpkgs.overlays = [
      inputs.spotx-nix.overlays.default
      (final: prev: import ../pkgs { pkgs = final; })
    ];
  }

  #grub
  {
    boot.loader.grub = {
      enable = true;
      theme = ../grub-theme;
      useOSProber = true;
      device = "/dev/disk/by-id/ata-Apacer_AS340_480GB_AFLJ1451210075";
      efiSupport = false;
      memtest86.enable = true;
    };

    networking.hostName = "winarowk";

    system.stateVersion = "26.05";
  }

  #локаль
  {
    time.timeZone = "Europe/Moscow";

    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "ru_RU.UTF-8";
      LC_IDENTIFICATION = "ru_RU.UTF-8";
      LC_MEASUREMENT = "ru_RU.UTF-8";
      LC_MONETARY = "ru_RU.UTF-8";
      LC_NAME = "ru_RU.UTF-8";
      LC_NUMERIC = "ru_RU.UTF-8";
      LC_PAPER = "ru_RU.UTF-8";
      LC_TELEPHONE = "ru_RU.UTF-8";
      LC_TIME = "ru_RU.UTF-8";
    };

    services.xserver.xkb = {
      layout = "us,ru";
      options = "grp:alt_shift_toggle";
    };
  }

  {
    users.users."winarowk" = {
      isNormalUser = true;
      description = "winarowk";

      extraGroups = [
        "networkmanager"
        "wheel"
        "adbusers"
        "libvirtd"
      ];
    };
  }

  {
    home-manager = {

      useGlobalPkgs = true;
      useUserPackages = true;
      extraSpecialArgs = { inherit inputs; };

      # старые конфиги не затираются, а переименовываются
      backupFileExtension = "hm-backup";

      users.winarowk = import ../home;
    };
  }

  {
    services.gnome.gnome-keyring.enable = true;
    security.pam.services.sddm.enableGnomeKeyring = true;
  }

  #polkit
  {
    security.polkit.enable = true;
    security.polkit.enablePkexecWrapper = true;

    systemd.user.services.polkit-gnome-authentication-agent = {

      description = "Polkit authentication agent";
      wantedBy = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
        Restart = "on-failure";
      };
    };
  }

  {
    programs.nix-ld.enable = true;
    services.flatpak.enable = true;
  }
]
