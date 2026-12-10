# Основа системы: Nix, пакеты, загрузка, язык, пользователь, безопасность.
{ lib, pkgs, inputs, ... }:

# Каждый блок ниже отвечает за отдельную область; mkMerge объединяет настройки модулей.
lib.mkMerge [
  # Nix
  {
    nixpkgs.config.allowUnfree = true;

    # Flakes и новая команда nix необходимы для сборки конфигурации из flake.nix.
    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    # Автоматически удалять поколения store старше двух недель и оптимизировать хранилище.
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
    nix.settings.auto-optimise-store = true;
  }

  # Оверлеи
  {
    nixpkgs.overlays = [
      inputs.spotx-nix.overlays.default
      (final: prev: import ../pkgs { pkgs = final; })
    ];
  }

  # Загрузчик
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
    # Версия совместимости параметров; обычно остаётся на уровне первоначальной установки.
    system.stateVersion = "26.05";
  }

  # Локализация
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

  # Пользователи системы.
  {
    users.users."winarowk" = {
      isNormalUser = true;
      description = "winarowk";
      # wheel — администрирование через sudo; остальные группы дают доступ к сети,
      # Android Debug Bridge и libvirt без отдельной настройки прав.
      extraGroups = [ "networkmanager" "wheel" "adbusers" "libvirtd" ];
    };
  }

  # Home Manager
  {
    home-manager = {
      # Home Manager использует общий nixpkgs и размещает пользовательские пакеты в профиле.
      useGlobalPkgs = true;
      useUserPackages = true;
      extraSpecialArgs = { inherit inputs; };
      # Существующие файлы при конфликте сохраняются с этим суффиксом.
      backupFileExtension = "hm-backup";

      users.winarowk = import ../home;
    };
  }

  # polkit.
  {
    security.polkit.enable = true;
    security.polkit.enablePkexecWrapper = true;

    systemd.user.services.polkit-gnome-authentication-agent = {
      # Агент появляется вместе с графической сессией и показывает запросы авторизации.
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

  # nix-ld помогает запускать сторонние динамические бинарники; Flatpak добавляет поддержку Flatpak-приложений.
  {
    programs.nix-ld.enable = true;
    services.flatpak.enable = true;
  }
]
