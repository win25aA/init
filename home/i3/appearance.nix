# Polybar: панели для каждого монитора; цвета подставляет Matugen.
{ lib, config, pkgs, ... }:

let
  monitors = import ./monitors.nix;

  # Polybar из nixpkgs по умолчанию собирается без модуля i3 — включаем поддержку.
  polybar = pkgs.polybar.override { i3Support = true; };

  # Ссылка на цвет из matugen-файла (include-file ниже) в синтаксисе polybar.
  color = name: "\${colors.${name}}";

  # Простой генератор INI-секций: конфиг собирается из Nix-структур.
  # Булевы значения переводятся в true/false, иначе toString(false) даёт "".
  mkIni = sections: lib.concatStringsSep "\n" (lib.mapAttrsToList (name: pairs:
    "[${name}]\n"
    + lib.concatStringsSep "\n" (lib.mapAttrsToList (key: value: "${key} = ${
      if builtins.isBool value then (if value then "true" else "false") else toString value
    }") pairs)
    + "\n"
  ) sections);

  # Отдельная панель на каждый монитор; трей — только на основном.
  barSections = builtins.listToAttrs (map (m: {
    name = "bar/${m.name}";
    value = {
      monitor = m.name;
      monitor-strict = true;
      width = "100%";
      height = 19;
      modules-left = "i3";
      modules-right = "cpu memory filesystem date";
      module-margin-left = 2;
      module-margin-right = 2;
      font-0 = "DejaVu Sans Mono:size=10";
      background = color "background";
      foreground = color "foreground";
      # Без этого панели на i3 перекрываются окнами и не ловят клики.
      wm-restack = "i3";
      override-redirect = false;
    } // lib.optionalAttrs m.primary {
      tray-position = "right";
      tray-padding = 3;
      tray-maxsize = 14;
      tray-background = color "background";
    };
  }) monitors);
in
{
  home.packages = [ polybar ];

  xdg.configFile."polybar/config.ini".text =
    # Цвета генерирует Matugen (шаблон polybar в matugen.nix); до первого
    # запуска Matugen файла нет, и панели не поднимутся.
    "include-file = ${config.xdg.configHome}/polybar/matugen-colors.ini\n\n"
    + mkIni (barSections // {
      # Рабочие столы: только столы этого монитора (all-outputs=false в Waybar),
      # без прокрутки (disable-scroll), как было раньше.
      "module/i3" = {
        type = "internal/i3";
        pin-workspaces = true;
        show-urgent = true;
        index-sort = true;
        enable-scroll = false;
        format = "<label-state>";
        label-focused = "%index%";
        label-focused-background = color "primary";
        label-focused-foreground = color "on_primary";
        label-focused-padding = 1;
        label-unfocused = "%index%";
        label-unfocused-foreground = color "foreground";
        label-unfocused-padding = 1;
        label-visible = "%index%";
        label-visible-foreground = color "foreground";
        label-visible-padding = 1;
        label-urgent = "%index%";
        label-urgent-background = color "error";
        label-urgent-foreground = color "on_error";
        label-urgent-padding = 1;
      };

      "module/cpu" = {
        type = "internal/cpu";
        interval = 5;
        label = "CPU %percentage:2%%";
      };

      "module/memory" = {
        type = "internal/memory";
        interval = 5;
        label = "RAM %used%";
      };

      "module/filesystem" = {
        type = "internal/fs";
        mount-0 = "/";
        interval = 5;
        label-mounted = "DISK %free%";
      };

      "module/date" = {
        type = "internal/date";
        interval = 5;
        date = "%a %d %b";
        time = "%H:%M";
        label = "%date% %time%";
      };
    });

  # Каждая панель — отдельный процесс; -r перезапускает панель при правке конфига.
  xsession.windowManager.i3.config.startup = map (m: {
    command = "${polybar}/bin/polybar -r ${m.name}";
    notification = false;
  }) monitors;
}
