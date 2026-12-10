# Личные настройки пользователя winarowk (Home Manager).
{ ... }:

{
  imports = [
    ./hyprland # Hyprland: settings.lua, binds.lua, animations.lua
    ./sway # SwayFX: настройки, горячие клавиши, оформление
    ./wofi.nix # Минималистичный лаунчер в цветах Matugen
    ./wallpaper.nix # Смена обоев, Matugen и swaybg
    ./noctalia # Бар и оболочка Noctalia
    ./terminal.nix # kitty, fastfetch, btop
    ./yazi.nix # Минималистичный файловый менеджер, цвета из Matugen
    ./fish.nix # Fish, PATH и npm
    ./fish-commands.nix
    ./theming.nix # GTK/Qt и курсор
    ./matugen.nix # Цвета из обоев для всех программ
  ];

  # Версия совместимости Home Manager. Не менять просто ради обновления пакетов.
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
