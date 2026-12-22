# Личные настройки пользователя winarowk (Home Manager).
{ ... }:

{
  imports = [
    ./sway # SwayFX: настройки, горячие клавиши, оформление
    ./desktop-tools # Wofi и Yazi
    ./terminal.nix # kitty, fastfetch, btop
    ./fish.nix # Fish, PATH и npm
    ./fish-commands.nix
    ./theming.nix # GTK/Qt и курсор
    ./matugen.nix # Цвета из обоев для всех программ
    ./qutebrowser.nix # Браузер с палитрой matugen
  ];


  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
