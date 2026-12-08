# Личные настройки пользователя winarowk (Home Manager).
{ pkgs, ... }:

{
  imports = [
    ./hyprland # Hyprland: settings.lua, binds.lua, animations.lua
    ./sway.nix # SwayFX
    ./noctalia # Оболочка Noctalia (пока без её бара)
    ./waybar.nix # Часы и трей в углах основного монитора
    ./fuzzel.nix # Лаунчер приложений без иконок
    ./wallpaper.nix # Минималистичный выбор обоев
    ./screenshots.nix # Скриншоты области и монитора в фокусе
    ./terminal.nix # kitty, fastfetch, btop
    ./fish.nix # Fish, PATH и npm
    ./fish-commands.nix
    ./theming.nix # GTK/Qt и курсор
    ./matugen.nix # Цвета из обоев для всех программ
  ];

  # Версия совместимости Home Manager. Не менять просто ради обновления пакетов.
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
