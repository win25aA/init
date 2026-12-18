# Личные настройки пользователя winarowk (Home Manager).
{ ... }:

{
  imports = [
    ./sway # SwayFX: настройки, горячие клавиши, оформление
    ./i3 # i3: отдельная X11-сессия рядом со Sway
    ./desktop-tools # Wofi, Yazi и простая установка фиксированных обоев
    ./terminal.nix # kitty, fastfetch, btop
    ./fish.nix # Fish, PATH и npm
    ./fish-commands.nix
    ./theming.nix # GTK/Qt и курсор
    ./matugen.nix # Цвета из обоев для всех программ
  ];


  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
