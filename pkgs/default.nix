# Собственные пакеты
{ pkgs }:

{
  spotify-session     = pkgs.callPackage ./spotify-session.nix { };
  simple-sddm-2-theme = pkgs.callPackage ./simple-sddm-2-theme.nix { };
}
