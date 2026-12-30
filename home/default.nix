
{ ... }:

{
  imports = [
    # ./sway
    ./i3
    ./desktop-tools
    ./terminal.nix
    ./fish-commands.nix
    ./theming.nix 
    ./matugen.nix 
  ];

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
