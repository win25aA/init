{
  config,
  lib,
  pkgs,
  ...
}:

lib.mkMerge [

  {
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    boot.initrd.kernelModules = [
      "nvidia"
      "nvidia_modeset"
      "nvidia_uvm"
      "nvidia_drm"
    ];
    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.nvidia = {
      open = false;
      modesetting.enable = true;
      powerManagement.enable = false;
      powerManagement.finegrained = false;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    };

    environment.systemPackages = [ pkgs.nvtop ];
  }

  #pipewire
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

  {
    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true;
  }

  #smartd
  {
    boot.supportedFilesystems = [ "btrfs" ];

    services.smartd.enable = true;

    fileSystems."/mnt/games" = {
      device = "/dev/disk/by-uuid/3f80c736-41e1-4e16-a46e-716f4650aa8b";
      fsType = "ext4";

      # nofail: диски не всегда воткнуты, чтобы не ловить emergency shell при загрузке
      options = [
        "users"
        "nofail"
        "x-systemd.automount"
        "exec"
      ];
    };

    fileSystems."/mnt/harddisk" = {
      device = "/dev/disk/by-uuid/d2e1449e-2887-467a-a02c-44369a75cfc3";
      fsType = "btrfs";

      options = [ "nofail" ];
    };

    zramSwap.enable = true;
  }

  {
    # Печать: CUPS + драйверы и обнаружение сетевых принтеров через Avahi/mDNS.
    services.printing = {
      enable = true;
      drivers = with pkgs; [
        gutenprint
        hplip
      ];
    };

    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    environment.systemPackages = with pkgs; [
      system-config-printer
    ];
  }

  {

    services.usbmuxd.enable = true;

    services.udev.extraRules = ''
      SUBSYSTEM=="usb", ATTR{idVendor}=="0e8d", MODE="0666", GROUP="users"
    '';
  }
]
