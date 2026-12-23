
{ ... }:

{
  imports = [
    ./sway 
    ./desktop-tools 
    ./terminal.nix 
    ./fish.nix 
    ./fish-commands.nix
    ./theming.nix 
    ./matugen.nix 
    ./qutebrowser.nix 
  ];

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
