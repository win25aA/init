
{ ... }:

{
  imports = [
    ./hardware-configuration.nix 
    ./base.nix 
    ./hardware.nix 
    ./network.nix 
    ./desktop.nix 
    ./programs.nix 
  ];
}
