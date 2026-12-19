# Polybar: панели для каждого монитора; цвета подставляет Matugen.
# Панели запускает systemd-сервис пользователя: Home Manager стартует его
# вместе с сессией и сам перезапускает при каждом nrs (X-Restart-Triggers),
# поэтому новый конфиг подхватывается без перелогина. Свежие цвета Matugen —
# через `systemctl --user restart polybar`.
{ config, pkgs, ... }:

let
  # Polybar из nixpkgs по умолчанию собирается без модуля i3 — включаем поддержку.
  polybar = pkgs.polybar.override { i3Support = true; };
in
{
  services.polybar = {
    enable = true;
    package = polybar;

    # Обе панели запускаются в фоне; systemd держит их живыми.
    script = ''
      polybar DVI-D-0 &
      polybar HDMI-0 &
    '';

    # Обычный текстовый конфиг polybar, как в любом туториале. Запись ''${colors.X}
    # — это просто ${colors.X} для polybar: '' перед ${ экранирует конструкцию
    # в Nix. Сами цвета приходят из matugen-colors.ini (шаблон polybar
    # в matugen.nix).
    extraConfig = ''
      include-file = ${config.xdg.configHome}/polybar/matugen-colors.ini

      ; Основной монитор: с треем.
      [bar/DVI-D-0]
      monitor = DVI-D-0
      monitor-strict = true
      width = 100%
      height = 19
      modules-left = i3
      modules-right = tray cpu memory filesystem date
      ; Отступы — только с суффиксом px: без него polybar считает значение
      ; «символами» шрифта. 5px+5px = 10px между модулями — как в Waybar
      ; (spacing 4 + padding 0 3px у каждого модуля).
      module-margin-left = 5px
      module-margin-right = 5px
      ; Шрифт как в терминале (kitty: FreeMono), а размер — точь-в-точь как в
      ; Waybar (CSS: font-size: 10px, height панели 19).
      font-0 = FreeMono:pixelsize=10
      background = ''${colors.background}
      foreground = ''${colors.foreground}
      ; Без этого панели на i3 перекрываются окнами и не ловят клики.
      wm-restack = i3
      override-redirect = false

      ; Второй монитор: без трея.
      [bar/HDMI-0]
      monitor = HDMI-0
      monitor-strict = true
      width = 100%
      height = 19
      modules-left = i3
      modules-right = cpu memory filesystem date
      module-margin-left = 5px
      module-margin-right = 5px
      font-0 = FreeMono:pixelsize=10
      background = ''${colors.background}
      foreground = ''${colors.foreground}
      wm-restack = i3
      override-redirect = false

      ; Рабочие столы: только столы этого монитора, без прокрутки — как было в Waybar.
      ; Padding 6px по бокам лейблов — как у кнопок воркспейсов в Waybar
      ; (#workspaces button { padding: 0 6px }).
      [module/i3]
      type = internal/i3
      pin-workspaces = true
      show-urgent = true
      index-sort = true
      enable-scroll = false
      format = <label-state>
      label-focused = %index%
      label-focused-background = ''${colors.primary}
      label-focused-foreground = ''${colors.on_primary}
      label-focused-padding = 6px
      label-unfocused = %index%
      label-unfocused-foreground = ''${colors.foreground}
      label-unfocused-padding = 6px
      label-visible = %index%
      label-visible-foreground = ''${colors.foreground}
      label-visible-padding = 6px
      label-urgent = %index%
      label-urgent-background = ''${colors.error}
      label-urgent-foreground = ''${colors.on_error}
      label-urgent-padding = 6px

      ; Иконки приложений; подключён только в панель основного монитора.
      ; Размер 74% от высоты панели ≈ 14px — как icon-size в Waybar.
      [module/tray]
      type = internal/tray
      tray-spacing = 3px
      tray-padding = 1px
      tray-size = 74%

      [module/cpu]
      type = internal/cpu
      interval = 5
      ; Как в Waybar: «CPU 7%», без выравнивания до двух знаков.
      label = CPU %percentage%%

      [module/memory]
      type = internal/memory
      interval = 5
      label = RAM %used%

      [module/filesystem]
      type = internal/fs
      mount-0 = /
      interval = 5
      label-mounted = DISK %free%

      [module/date]
      type = internal/date
      interval = 5
      date = %a %d %b
      time = %H:%M
      label = %date% %time%
    '';
  };

  # Модуль Home Manager привязывает сервис к tray.target, который в i3-сессии
  # не поднимается; дополнительно подключаем к graphical-session.target — его
  # NixOS активирует при входе в сессию.
  systemd.user.services.polybar = {
    # graphical-session.target поднимается раньше, чем i3 пропишет свой
    # IPC-сокет; без ожидания модуль i3 в polybar отключается навсегда
    # («Could not find i3 socket») и воркспейсы на панелях не появляются.
    # Ждём сокет до 10 секунд, потом стартуем в любом случае.
    Service.ExecStartPre =
      "${pkgs.bash}/bin/bash -c 'for i in {1..50}; do ${pkgs.i3}/bin/i3 --get-socketpath >/dev/null 2>&1 && break; ${pkgs.coreutils}/bin/sleep 0.2; done'";
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
