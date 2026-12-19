# Личные настройки пользователя winarowk (Home Manager).
{ ... }:

{
  imports = [
    ./i3 # i3: настройки, горячие клавиши, оформление
    ./desktop-tools # Rofi и Yazi
    ./terminal.nix # kitty, fastfetch, btop
    ./fish.nix # Fish, PATH и npm
    ./fish-commands.nix
    ./theming.nix # GTK/Qt и курсор
    ./matugen.nix # Цвета из обоев для всех программ
  ];


  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
