# Железо: видеокарта, звук, Bluetooth, диски, печать, телефоны.
{ config, lib, pkgs, ... }:

lib.mkMerge [
  # NVIDIA этого ПК. Набор модулей, драйвер и переменные Sway в desktop.nix подобраны для этой видеокарты.
  {
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    boot.initrd.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];
    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.nvidia = {
      open = false;
      modesetting.enable = true;
      powerManagement.enable = false;
      powerManagement.finegrained = false;
      nvidiaSettings = true;
      # Выбрана legacy-ветка 580; при смене ветки драйвера проверить совместимость с GPU.
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    };

    environment.systemPackages = [ pkgs.nvtopPackages.nvidia ];
  }

  # Звук
  {
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;

    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    environment.systemPackages = with pkgs; [
      socat
      playerctl
    ];
  }

  # Bluetooth.
  {
    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true;
  }

  # Дополнительные диски этого ПК: UUID не зависит от того, как ядро назовёт устройство (/dev/sdX).
  {
    boot.supportedFilesystems = [ "btrfs" ];

    services.smartd.enable = true;

    fileSystems."/mnt/games" = {
      device = "/dev/disk/by-uuid/3f80c736-41e1-4e16-a46e-716f4650aa8b";
      fsType = "ext4";
      # Игры: монтировать при обращении, не блокировать загрузку при отсутствии диска;
      # users разрешает обычному пользователю монтирование, exec — запуск файлов с раздела.
      options = [ "users" "nofail" "x-systemd.automount" "exec" ];
    };

    fileSystems."/mnt/harddisk" = {
      device = "/dev/disk/by-uuid/d2e1449e-2887-467a-a02c-44369a75cfc3";
      fsType = "btrfs";
      # Диск необязателен для загрузки системы.
      options = [ "nofail" ];
    };

    zramSwap.enable = true;
  }

  # Печать
  {
    services.printing.enable = true;
  }

  # iPhone, Android, Nintendo Switch, MediaTek.
  {
    # iPhone
    services.usbmuxd.enable = true;

    # Nintendo Switch
    programs.ns-usbloader.enable = true;

    # MediaTek (прошивка/сервисный режим): USB-устройства этого производителя доступны группе users.
    services.udev.extraRules = ''
      SUBSYSTEM=="usb", ATTR{idVendor}=="0e8d", MODE="0666", GROUP="users"
    '';
  }
]
